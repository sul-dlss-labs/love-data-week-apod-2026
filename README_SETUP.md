# APOD NASA Rails Website

A simple Ruby on Rails website for viewing NASA's Astronomy Picture of the Day (APOD).

## Features

- Clean, modern home page with date input
- Integration with NASA's APOD API
- Display of APOD images and videos with descriptions
- Responsive design

## Setup

### Prerequisites

- Ruby 3.2+
- Rails 8.0+
- Bundler

### Installation

1. Navigate to the project directory:
```bash
cd /Users/petucket/Sites/development/love-data-week-apod-2026
```

2. Install dependencies (already done):
```bash
bundle install
```

### API Key Setup

To use the NASA APOD API, you need an API key. You have two options:

#### Option 1: Use Demo Key (Limited)
By default, the app uses `DEMO_KEY` which has limited requests. This is useful for testing.

#### Option 2: Get Your Own API Key
1. Visit https://api.nasa.gov/
2. Sign up for a free API key
3. Set the environment variable in your terminal:
```bash
export NASA_API_KEY="your_api_key_here"
```

### Running the Server

1. Start the Rails development server:
```bash
bin/rails server
```

2. Open your browser and navigate to:
```
http://localhost:3000
```

3. Enter a date (or use today's date) and click "Get APOD" to fetch the astronomy picture and description.

## Usage

1. On the home page, use the date picker to select a date
2. Click "Get APOD" to fetch the picture/video and description
3. The APOD data will be displayed including:
   - Title
   - Date
   - Image or video
   - Explanation/Description
   - Copyright information (if available)

## Files Modified

- `config/routes.rb` - Added routes for home and APOD display
- `app/controllers/pages_controller.rb` - Added logic to fetch from NASA API
- `app/views/pages/home.html.erb` - Created home page with styling
- `Gemfile` - Added `http` gem for API requests

## Project Structure

```
.
├── app/
│   ├── controllers/
│   │   └── pages_controller.rb
│   ├── views/
│   │   └── pages/
│   │       └── home.html.erb
│   └── ...
├── config/
│   ├── routes.rb
│   └── ...
├── Gemfile
└── README_SETUP.md
```

## Notes

- The app uses the HTTP gem for making API requests to NASA's servers
- Images and videos are loaded directly from NASA's servers
- The demo API key has rate limiting; get your own for production use
- Dates should be in YYYY-MM-DD format (handled by HTML date input)

## Troubleshooting

- **"API Error" messages**: Check your internet connection and API key
- **No image displayed**: Some dates may not have APOD data available
- **Rate limiting**: If using DEMO_KEY, you may hit rate limits. Get your own API key from https://api.nasa.gov/
