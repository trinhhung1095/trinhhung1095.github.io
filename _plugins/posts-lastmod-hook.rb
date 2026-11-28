#!/usr/bin/env ruby
# Populate last-modified metadata from Git history when available.
Jekyll::Hooks.register :posts, :post_init do |post|
  next unless File.directory?(".git")

  count = `git rev-list --count HEAD "#{post.path}" 2>/dev/null`.to_i
  if count > 1
    modified = `git log -1 --pretty="%ad" --date=iso "#{post.path}" 2>/dev/null`.strip
    post.data["last_modified_at"] = modified unless modified.empty?
  end
end
