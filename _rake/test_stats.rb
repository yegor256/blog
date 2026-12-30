# frozen_string_literal: true

# SPDX-FileCopyrightText: Copyright (c) 2014-2026 Yegor Bugayenko
# SPDX-License-Identifier: MIT

require 'date'
require 'English'
require 'jekyll'
require 'shellwords'
require 'tmpdir'
require_relative '../_plugins/stats'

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

Dir.mktmpdir do |dir|
  site = Jekyll::Site.new(Jekyll.configuration('source' => dir, 'destination' => File.join(dir, '_site')))
  post = Struct.new(:content, :date)
  site.posts.docs.push(
    post.new('OCL shared shared', Date.new(2013, 12, 29)),
    post.new('shared modern', Date.new(2014, 1, 1))
  )
  generator = Jekyll::AStatsGenerator.new
  generator.define_singleton_method(:qbash) { |*_args| system(RbConfig.ruby, '-e', 'exit 0') }
  generator.generate(site)
  months = File.readlines(File.join(dir, '_temp/stats/stats.dat'), chomp: true)
  expected = ['2014-01 2'] + (2..12).map { |month| format('2014-%02d 0', month) }
  raise "Incorrect monthly counts: #{months.inspect}, expected #{expected.inspect}" unless months == expected
  words = File.readlines(File.join(dir, '_temp/stats/words.txt'), chomp: true)
  expected = %w[modern OCL shared]
  raise "Incorrect unique word list: #{words.inspect}, expected #{expected.inspect}" unless words == expected
end

puts 'Word counting regression tests passed'
