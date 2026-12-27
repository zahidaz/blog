# frozen_string_literal: true

require 'cgi'

# Keep cover changes independent of the article history used by posts-lastmod-hook.
Jekyll::Hooks.register :site, :post_read do |site|
  covers = site.data.fetch('post_covers')
  site.posts.docs.each do |post|
    slug = post.data['slug']
    cover = covers[slug]
    next unless cover

    post.data['image'] = {
      'path' => "/assets/img/posts/unsplash/#{slug}.jpg",
      'alt' => cover.fetch('alt')
    }
  end
end

# Chirpy uses the alt text as its cover caption. Keep the descriptive alt on
# the image and use the visible caption to credit the original photograph.
Jekyll::Hooks.register :posts, :post_render do |post|
  cover = post.site.data['post_covers'][post.data['slug']]
  next unless cover

  name = CGI.escapeHTML(cover.fetch('photographer'))
  source = CGI.escapeHTML(cover.fetch('source'))
  credit = %(Photo by <a href="#{source}">#{name}</a> on <a href="https://unsplash.com/">Unsplash</a>)
  post.output.sub!(%r{(<figcaption\b[^>]*>)#{Regexp.escape(cover.fetch('alt'))}</figcaption>}) do
    "#{Regexp.last_match(1)}#{credit}</figcaption>"
  end
end
