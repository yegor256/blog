/**
 * SPDX-FileCopyrightText: Copyright (c) 2014-2026 Yegor Bugayenko
 * SPDX-License-Identifier: MIT
 */

/*globals $:false, window:false, document:false */

if (typeof($) != 'undefined') {
  $(function() {
    'use strict';
    $('#search-query').focus(function() {
      $('.google').css('visibility', 'visible');
    }).blur(function() {
      $('.google').css('visibility', 'hidden');
    });
    $(document).on('keydown', function(e) {
      if ($(e.target).is('input, textarea')) {
        return;
      }
      if ((e.key === 'f' || e.key === 'F') && !e.altKey && !e.ctrlKey && !e.metaKey) {
        e.preventDefault();
        const $f = $('#search-query');
        $f.focus();
        $f.attr('placeholder', '');
      }
    });
    $('article a[href]').each(function () {
      const href = $(this).attr('href');
      if (!href.startsWith('http') || href.includes(location.hostname)) {
        return;
      }
      if ($(this).find('img').length > 0) {
        return;
      }
      $(this).addClass('external');
      // no need to add an image:
      // $(this).append('<img src="/images/icons/link.svg" class="link" alt="external"/>');
    });
    $('h2, h3').each(
      function (idx, element) {
        var $element = $(element), id = $element.attr('id');
        if (id) {
          $element.attr('name', id).append(
            $('<a/>').addClass('link')
              .attr('href', '#' + id)
              .append('<i class="icon icon-link notranslate"></i>')
          );
        }
      }
    );
  });
}
