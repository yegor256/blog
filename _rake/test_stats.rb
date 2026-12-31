# frozen_string_literal: true

# SPDX-FileCopyrightText: Copyright (c) 2014-2026 Yegor Bugayenko
# SPDX-License-Identifier: MIT

require 'jekyll'
require 'stringio'
require 'tmpdir'
require_relative '../_plugins/stats'

Dir.mktmpdir do |dir|
  posts = File.join(dir, '_posts')
  FileUtils.mkdir_p(posts)
  File.write(File.join(posts, '2026-01-01-example.md'), "---\nlayout: null\n---\nUS us\n")
  site = Jekyll::Site.new(Jekyll.configuration('source' => dir, 'destination' => File.join(dir, '_site')))
  site.read
  log = StringIO.new
  previous = $stdout
  begin
    $stdout = log
    html = Liquid::Template.parse('{% wordcount %}').render!('site' => site.site_payload['site'])
  ensure
    $stdout = previous
  end
  raise "Incorrect word count in HTML: #{html}" unless html.include?('2 words in the entire blog,') &&
                                                       html.include?("<a href='/words.txt'>1</a> unique ones")
  raise "Incorrect unique word count in log: #{log.string}" unless
    log.string.include?('2 words in the entire blog, 1 uniques')
end

words = Jekyll.all_words(
  [
    'Before',
    '{% highlight java %}',
    'int x = 1;',
    '{% endhighlight %}',
    'Middle prose survives.',
    '{% highlight ruby %}',
    'y = 2',
    '{% endhighlight %}',
    'After'
  ].join("\n")
)
expected = %w[before middle prose survives after]
raise "Prose between code blocks is not counted: #{words.inspect}, expected #{expected.inspect}" unless words == expected

puts 'Word counting regression tests passed'
