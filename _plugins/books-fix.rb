Jekyll::Hooks.register :site, :post_read do |site|
  books = site.data["books"]
  fixes = site.data["books_fix"]
  next unless books.is_a?(Array) && fixes.is_a?(Hash)
  books.each do |b|
    fix = fixes[b["id"].to_s] or next
    %w[read read_count reads].each { |k| b[k] = fix[k] if fix.key?(k) }
  end
end
