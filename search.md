---
layout: page
title: Tìm kiếm
permalink: /search/
---

<div class="page-search">
  <label class="visually-hidden" for="page-search-input">Từ khóa tìm kiếm</label>
  <input id="page-search-input" type="search" placeholder="Tìm bài viết... (gõ không dấu cũng được)" autocomplete="off">
  <p id="page-search-status" class="text-muted mt-3">Nhập từ khóa để tìm trong toàn bộ bài viết.</p>
  <div id="page-search-results" class="topic-post-list"></div>
</div>

<script>
  (function () {
    var input = document.getElementById('page-search-input');
    var results = document.getElementById('page-search-results');
    var status = document.getElementById('page-search-status');
    var posts = [];

    function normalize(text) {
      return (text || '').toLowerCase().normalize('NFD')
        .replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd');
    }
    function escapeHtml(text) {
      return (text || '').replace(/[&<>"']/g, function (ch) {
        return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[ch];
      });
    }
    function render() {
      var query = input.value.trim();
      var tokens = normalize(query).split(/\s+/).filter(Boolean);
      if (!tokens.length) {
        status.textContent = 'Nhập từ khóa để tìm trong toàn bộ bài viết.';
        results.innerHTML = '';
        return;
      }
      var matched = posts.filter(function (post) {
        var haystack = normalize([post.title, post.categories, post.tags, post.content].join(' '));
        return tokens.every(function (token) { return haystack.indexOf(token) !== -1; });
      });
      status.textContent = matched.length
        ? 'Tìm thấy ' + matched.length + ' bài viết cho “' + query + '”.'
        : 'Không tìm thấy bài viết phù hợp với “' + query + '”.';
      results.innerHTML = matched.map(function (post) {
        var meta = [post.categories, post.tags].filter(Boolean).join(' · ');
        return '<a class="topic-post-item" href="' + escapeHtml(post.url) + '">' +
          '<strong>' + escapeHtml(post.title) + '</strong>' +
          (meta ? '<small>' + escapeHtml(meta) + '</small>' : '') +
          '<small>' + escapeHtml((post.content || '').slice(0, 200)) + '…</small></a>';
      }).join('');
    }

    fetch('{{ "/assets/js/data/search.json" | relative_url }}')
      .then(function (res) { if (!res.ok) throw new Error(res.status); return res.json(); })
      .catch(function () {
        return fetch('{{ "/search.json" | relative_url }}').then(function (res) { return res.json(); });
      })
      .then(function (data) { posts = Array.isArray(data) ? data : []; render(); })
      .catch(function () { status.textContent = 'Không tải được dữ liệu tìm kiếm, bạn thử tải lại trang nhé.'; });

    input.addEventListener('input', render);
    var initial = new URLSearchParams(window.location.search).get('q');
    if (initial) input.value = initial;
    input.focus();
  })();
</script>
