# frozen_string_literal: true

# SPDX-FileCopyrightText: Copyright (c) 2014-2026 Yegor Bugayenko
# SPDX-License-Identifier: MIT

require 'jekyll'
require 'nokogiri'
require_relative '../_plugins/disqus'
require_relative '../_plugins/tagging'

html = Liquid::Template.parse('{{ page | yb_page_tags }}').render!(
  'page' => { 'tags' => %w[jcabi maven http] }
)
links = Nokogiri::HTML.fragment(html).css('a')
jcabi = links.find { |link| link['href'] == '/tag/jcabi.html' }
raise 'jcabi tag is missing' unless jcabi
raise "Wrong jcabi icon: #{jcabi}" unless jcabi.at_css('img')['src'] == '/images/icons/jcabi-white.svg'
raise "Redundant jcabi icon alternative: #{jcabi}" unless jcabi.at_css('img')['alt'] == ''
raise "Wrong jcabi tag text: #{jcabi}" unless jcabi.text == 'jcabi'
maven = links.find { |link| link['href'] == '/tag/maven.html' }
raise "Maven tag changed: #{maven}" unless maven&.at_css('img')&.[]('alt') == 'Maven'
http = links.find { |link| link['href'] == '/tag/http.html' }
raise "Plain tag changed: #{http}" unless http&.text == 'http' && http.at_css('img').nil?

puts 'Tagging regression tests passed'
