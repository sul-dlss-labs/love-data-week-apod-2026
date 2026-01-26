module PagesHelper
  def render_markdown(text)
    return "" if text.blank?

    markdown = Redcarpet::Markdown.new(
      Redcarpet::Render::HTML,
      autolink: true,
      space_after_headers: true,
      fenced_code_blocks: true
    )

    markdown.render(text).html_safe
  end
end
