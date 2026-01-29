class PagesController < ApplicationController
  def home
    @date = params[:date]
    @apod_data = nil
    @ai_image = nil
    @ai_description = nil
    @error = nil
  end

  def apod
    @date = params[:date]

    if @date.blank?
      @error = "Please enter a date"
      render :home
      return
    end

    begin
      # NASA APOD API endpoint
      Rails.logger.info("Starting APOD API call for date: #{@date}")
      api_url = "https://api.nasa.gov/planetary/apod"
      response = HTTP.get(api_url, params: {
        date: @date,
        api_key: Settings.nasa.api_key,
        thumbs: true
      })
      Rails.logger.info("APOD API call completed with status: #{response.status}")

      if response.status.success?
        @apod_data = JSON.parse(response.body.to_s)
        Rails.logger.info("APOD data parsed successfully for: #{@apod_data["title"]}")

        # Generate AI image from APOD description
        Rails.logger.info("Starting AI image generation")
        @ai_image = fetch_ai_generated_image(@apod_data["explanation"])
        Rails.logger.info("AI image generation completed")

        # Get AI description of NASA image
        image_url = @apod_data["url"]
        Rails.logger.info("Starting AI image description for NASA image at #{image_url}")
        @ai_description = fetch_ai_image_description(image_url)
        Rails.logger.info("AI image description completed")
      else
        Rails.logger.error("APOD API Error: #{response.status} - #{response.body.to_s}")
        @error = "Error fetching APOD data"
      end
    rescue => e
      @error = "APOD API Error: #{e.message}"
      Rails.logger.error(@error)
    end

    render :home
  end

  private

  def fetch_ai_generated_image(description)
    begin
      Rails.logger.info("AI Image Generation: Preparing payload")
      endpoint = Settings.stanford_ai.endpoint
      bearer_token = Settings.stanford_ai.bearer_token
      prompt_template = Settings.stanford_ai.prompt_template

      # Replace {DESCRIPTION} placeholder with actual APOD description
      prompt = prompt_template.gsub("{DESCRIPTION}", description)

      payload = {
        model: Settings.stanford_ai.model,
        prompt: prompt,
        n: 1,
        size: Settings.stanford_ai.size,
        response_format: Settings.stanford_ai.response_format
      }

      Rails.logger.info("AI Image Generation: Sending POST request to #{endpoint}")
      response = HTTP.auth("Bearer #{bearer_token}")
                      .post(endpoint, json: payload)
      Rails.logger.info("AI Image Generation: Response received with status #{response.status}")

      if response.status.success?
        Rails.logger.info("AI Image Generation: Successfully generated image")
        data = JSON.parse(response.body.to_s)
        data.dig("data", 0, "b64_json")
      else
        Rails.logger.error("AI Image Generation Error: #{response.status} - #{response.body.to_s}")
        nil
      end
    rescue => e
      Rails.logger.error("AI Image Generation Error: #{e.message}")
      nil
    end
  end

  def fetch_ai_image_description(image_url)
    begin
      Rails.logger.info("AI Image Description: Fetching image from #{image_url}")
      # Fetch the image from the URL
      image_response = HTTP.get(image_url)
      unless image_response.status.success?
        Rails.logger.warn("AI Image Description: Failed to fetch image, status: #{image_response.status}")
        return nil
      end
      Rails.logger.info("AI Image Description: Image fetched successfully, converting to base64")

      # Convert image to base64
      image_base64 = Base64.strict_encode64(image_response.body.to_s)

      # Create image data URL
      image_data_url = "data:image/jpeg;base64,#{image_base64}"

      # Get prompt template and replace placeholder
      prompt_template = Settings.stanford_ai.image_description_template
      prompt = prompt_template.gsub("{IMAGE_BASE64}", image_data_url)

      # Call chat completions endpoint
      chat_endpoint = Settings.stanford_ai.chat_endpoint
      bearer_token = Settings.stanford_ai.bearer_token
      chat_model = Settings.stanford_ai.chat_model

      payload = {
        model: chat_model,
        stream: false,
        messages: [
          {
            role: "user",
            content: [
              {
                type: "text",
                text: prompt
              },
              {
                type: "image_url",
                image_url: {
                  url: image_data_url
                }
              }
            ]
          }
        ]
      }

      Rails.logger.info("AI Image Description: Sending POST request to #{chat_endpoint}")
      response = HTTP.auth("Bearer #{bearer_token}")
                      .post(chat_endpoint, json: payload)
      Rails.logger.info("AI Image Description: Response received with status #{response.status}")

      if response.status.success?
        Rails.logger.info("AI Image Description: Successfully generated description")
        data = JSON.parse(response.body.to_s)
        data.dig("choices", 0, "message", "content")
      else
        Rails.logger.error("AI Description Error: #{response.status}")
        nil
      end
    rescue => e
      Rails.logger.error("AI Image Description Error: #{e.message}")
      nil
    end
  end
end
