# frozen_string_literal: true

# Allow preview copy to change independently of the article's last-modified date.
Jekyll::Hooks.register :site, :post_read do |site|
  descriptions = site.data.fetch('post_descriptions')
  site.posts.docs.each do |post|
    description = descriptions[post.data['slug']]
    post.data['description'] = description if description
  end
end
