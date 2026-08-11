(function () {
  'use strict';

  function base() {
    var b = document.querySelector('link[rel="canonical"]');
    var depth = document.location.pathname.split('/').filter(Boolean).length;
    var prefix = depth > 1 ? '../'.repeat(depth - 1) : '';
    return prefix;
  }

  function icon() {
    return '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m21 21-4.3-4.3"/></svg>';
  }

  var header = document.querySelector('.header-inner');
  if (!header) return;

  var toggle = document.createElement('button');
  toggle.className = 'search-toggle';
  toggle.setAttribute('aria-label', 'Search recipes');
  toggle.innerHTML = icon();
  header.appendChild(toggle);

  var panel = document.createElement('div');
  panel.className = 'search-panel';
  panel.setAttribute('role', 'search');
  panel.innerHTML =
    '<div class="search-box">' +
      '<input type="search" placeholder="Search recipes... (pancakes, chicken, dessert...)" aria-label="Search recipes">' +
      '<button class="search-close" aria-label="Close search">&#215;</button>' +
    '</div>' +
    '<div class="search-hint">Type to search all ' + (window.RECIPES_INDEX || []).length + ' recipes.</div>' +
    '<div class="search-results"></div>';
  document.body.appendChild(panel);

  var input = panel.querySelector('input');
  var results = panel.querySelector('.search-results');
  var hint = panel.querySelector('.search-hint');

  function open() {
    panel.classList.add('open');
    input.value = '';
    results.innerHTML = '<p class="search-empty">Start typing to see recipes...</p>';
    hint.style.display = '';
    setTimeout(function () { input.focus(); }, 50);
  }
  function close() {
    panel.classList.remove('open');
  }
  function togglePanel() {
    if (panel.classList.contains('open')) { close(); } else { open(); }
  }

  function resultHtml(r) {
    return '<a class="search-result" href="' + base() + r.u + '">' +
      '<img src="' + base() + r.i + '" alt="' + r.t + '" loading="lazy" width="56" height="56">' +
      '<span class="info"><strong>' + r.t + '</strong><span>' + r.c + ' &middot; ' + r.m + '</span></span>' +
    '</a>';
  }

  function render() {
    var q = input.value.trim().toLowerCase();
    if (!q) {
      results.innerHTML = '<p class="search-empty">Type at least one letter to search.</p>';
      return;
    }
    var list = (window.RECIPES_INDEX || []).filter(function (r) {
      return (r.t + ' ' + r.c + ' ' + r.m).toLowerCase().indexOf(q) !== -1;
    });
    if (!list.length) {
      results.innerHTML = '<p class="search-empty">No recipes match &ldquo;' + input.value + '&rdquo;.</p>';
      return;
    }
    results.innerHTML = list.slice(0, 8).map(resultHtml).join('');
  }

  toggle.addEventListener('click', togglePanel);
  panel.querySelector('.search-close').addEventListener('click', close);
  input.addEventListener('input', render);
  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') close();
    if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k') {
      e.preventDefault();
      togglePanel();
    }
    if (e.key === '/' && document.activeElement !== input) {
      e.preventDefault();
      open();
    }
  });
  document.addEventListener('click', function (e) {
    if (panel.classList.contains('open') && !panel.contains(e.target) && e.target !== toggle && !toggle.contains(e.target)) {
      close();
    }
  });
})();
