// SPDX-FileCopyrightText: Copyright (c) 2014-2026 Yegor Bugayenko
// SPDX-License-Identifier: MIT

const assert = require('node:assert/strict');
const fs = require('node:fs');
const test = require('node:test');
const vm = require('node:vm');

const html = fs.readFileSync('opensearch.html', 'utf8');
const script = html.match(/<script\b[^>]*>([\s\S]*?)<\/script>/)[1];

for (const query of ['C++', 'a&b=c#d?', '%2B', 'a+b c', '100%', 'hello world', '中文', '']) {
  test(`OpenSearch preserves ${JSON.stringify(query)}`, () => {
    let destination;
    vm.runInNewContext(script, {
      URL,
      URLSearchParams,
      window: {
        location: {
          href: `https://www.yegor256.com/opensearch.html?q=${encodeURIComponent(query)}`,
          replace: (url) => { destination = new URL(url); }
        }
      }
    });
    assert.equal(destination.origin, 'https://www.google.com');
    assert.equal(destination.pathname, '/search');
    assert.deepEqual([...destination.searchParams], [['q', query]]);
  });
}
