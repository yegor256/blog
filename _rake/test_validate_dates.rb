# frozen_string_literal: true

# SPDX-FileCopyrightText: Copyright (c) 2014-2026 Yegor Bugayenko
# SPDX-License-Identifier: MIT

require 'date'
require 'jekyll'
require_relative '../_plugins/validate_dates'

post = Struct.new(:date, :relative_path)
posts = Struct.new(:docs)
site = Struct.new(:posts)
generator = Jekyll::DateValidateGenerator.new
{
  '_posts/2026/mar/2026-03-04-example.md' => true,
  '_drafts/example.md' => true,
  '_posts/old_drafts/2026-03-04-example.md' => false,
  '_posts/_drafts/2026-03-04-example.md' => false,
  '_posts/2026/apr/2026-03-04-example.md' => false
}.each do |path, valid|
  error = begin
    generator.generate(site.new(posts.new([post.new(Date.new(2026, 3, 4), path)])))
    nil
  rescue RuntimeError => e
    e.message
  end
  if valid
    raise "Unexpected error for #{path}: #{error}" unless error.nil?
  else
    raise "Expected a wrong-path error for #{path}: #{error.inspect}" unless error&.start_with?("Wrong path of '#{path}'")
  end
end

puts 'Date validation regression tests passed'
