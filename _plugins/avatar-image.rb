# Decode the optimized profile image stored as text so GitHub's text-only
# repository connector can commit it safely.
require "base64"
Jekyll::Hooks.register :site, :after_init do |site|
  source = File.join(site.source, "_data", "avatar.b64")
  destination = File.join(site.source, "assets", "img", "avatar.jpg")
  if File.file?(source)
    FileUtils.mkdir_p(File.dirname(destination))
    encoded = File.read(source).gsub(/\s+/, "")
    File.binwrite(destination, Base64.strict_decode64(encoded))
  end
end
