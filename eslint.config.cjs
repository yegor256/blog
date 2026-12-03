// SPDX-FileCopyrightText: Copyright (c) 2014-2026 Yegor Bugayenko
// SPDX-License-Identifier: MIT

module.exports = [
  {
    files: ['**/*.js'],
    languageOptions: {
      ecmaVersion: 2019,
      sourceType: 'script'
    },
    rules: {
      'comma-dangle': 'off',
      'indent': ['error', 2],
      'max-len': ['error', { code: 100 }]
    }
  }
];
