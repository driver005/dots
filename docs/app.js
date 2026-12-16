(function () {
  'use strict';

  var chapters = window.BOOK_CHAPTERS || [];
  if (!chapters.length) return;

  var byId = new Map();
  var byFile = new Map();
  chapters.forEach(function (c, i) {
    c.index = i;
    byId.set(c.id, c);
    byFile.set(c.file, c);
  });

  var content = document.getElementById('content');
  var toc = document.getElementById('toc');
  var pager = document.getElementById('pager');
  var kicker = document.getElementById('kicker');
  var counter = document.getElementById('counter');
  var mobileCounter = document.getElementById('mobileCounter');
  var filterInput = document.getElementById('chapterFilter');
  var sidebar = document.getElementById('sidebar');
  var overlay = document.getElementById('overlay');
  var menuBtn = document.getElementById('menuBtn');
  var closeBtn = document.getElementById('closeBtn');
  var homeLink = document.getElementById('homeLink');
  var srStatus = document.getElementById('sr-status');

  var current = null;
  var pendingChapter = null;
  var awaitingChapter = false;

  function pad2(n) {
    return String(n).padStart(2, '0');
  }

  function buildToc() {
    var groups = [];
    var map = new Map();
    chapters.forEach(function (c) {
      if (!map.has(c.group)) {
        var g = { name: c.group, items: [] };
        map.set(c.group, g);
        groups.push(g);
      }
      map.get(c.group).items.push(c);
    });

    groups.forEach(function (g) {
      var wrap = document.createElement('div');
      wrap.className = 'toc-group mb-4';

      var label = document.createElement('p');
      label.className = 'px-3 pb-1 font-mono text-[11px] text-muted';
      label.textContent = g.name;
      wrap.appendChild(label);

      var list = document.createElement('ul');
      list.className = 'space-y-0.5';

      g.items.forEach(function (c) {
        var li = document.createElement('li');
        li.className = 'toc-item';
        li.dataset.title = c.title.toLowerCase();

        var a = document.createElement('a');
        a.href = '#' + c.id;
        a.className = 'toc-link flex min-h-10 items-center gap-2 rounded-md px-3 py-2 text-sm no-underline';
        a.dataset.chapter = c.id;
        a.setAttribute('hx-get', 'chapters/' + c.file);
        a.setAttribute('hx-target', '#content');
        a.setAttribute('hx-swap', 'none');

        var num = document.createElement('span');
        num.className = 'toc-num w-5 shrink-0 font-mono text-[11px] text-muted';
        num.textContent = c.id === 'start' ? '--' : pad2(c.index);

        var title = document.createElement('span');
        title.className = 'min-w-0 leading-snug';
        title.textContent = c.title;

        a.appendChild(num);
        a.appendChild(title);
        li.appendChild(a);
        list.appendChild(li);
      });

      wrap.appendChild(list);
      toc.appendChild(wrap);
    });

    if (window.htmx) htmx.process(toc);
  }

  function renderMarkdown(md) {
    var html = marked.parse(md);
    content.innerHTML = html;

    content.querySelectorAll('table').forEach(function (table) {
      var wrap = document.createElement('div');
      wrap.className = 'table-wrap';
      table.parentNode.insertBefore(wrap, table);
      wrap.appendChild(table);
    });
  }

  function makePagerLink(ch, direction) {
    var a = document.createElement('a');
    a.href = '#' + ch.id;
    a.className = 'pager-link no-underline' + (direction === 'next' ? ' next' : '');
    a.dataset.chapter = ch.id;
    a.setAttribute('hx-get', 'chapters/' + ch.file);
    a.setAttribute('hx-target', '#content');
    a.setAttribute('hx-swap', 'none');

    var label = document.createElement('span');
    label.className = 'pager-label';
    label.textContent = direction === 'prev' ? 'Previous' : 'Next';

    var title = document.createElement('span');
    title.className = 'pager-title';
    title.textContent = ch.title;

    a.appendChild(label);
    a.appendChild(title);
    return a;
  }

  function buildPager(ch) {
    pager.innerHTML = '';
    var prev = chapters[ch.index - 1];
    var next = chapters[ch.index + 1];

    if (prev) {
      pager.appendChild(makePagerLink(prev, 'prev'));
    } else {
      pager.appendChild(document.createElement('span'));
    }
    if (next) {
      pager.appendChild(makePagerLink(next, 'next'));
    } else {
      pager.appendChild(document.createElement('span'));
    }

    if (window.htmx) htmx.process(pager);
  }

  function setCurrent(ch) {
    current = ch;

    toc.querySelectorAll('.toc-link').forEach(function (a) {
      var active = a.dataset.chapter === ch.id;
      a.classList.toggle('is-active', active);
      if (active) {
        a.setAttribute('aria-current', 'page');
      } else {
        a.removeAttribute('aria-current');
      }
    });

    var activeLink = toc.querySelector('.toc-link.is-active');
    if (activeLink && activeLink.scrollIntoView) {
      activeLink.scrollIntoView({ block: 'nearest' });
    }

    kicker.textContent = ch.group;
    var count = pad2(ch.index + 1) + ' / ' + pad2(chapters.length);
    counter.textContent = count;
    mobileCounter.textContent = count;

    buildPager(ch);
    document.title = ch.title + ' — Emacs keys';
    srStatus.textContent = ch.title;
    history.replaceState(null, '', '#' + ch.id);
  }

  function showError() {
    content.innerHTML =
      '<h1>Could not load chapter</h1>' +
      '<p>Serve this folder over HTTP, for example <code>python3 -m http.server -d docs 8000</code>.</p>';
  }

  function loadChapter(ch) {
    if (!ch) return;
    pendingChapter = ch;
    awaitingChapter = true;
    closeDrawer();
    window.scrollTo(0, 0);
    if (!window.htmx) {
      showError();
      return;
    }
    htmx.ajax('GET', 'chapters/' + ch.file, {
      target: '#content',
      swap: 'none'
    });
  }

  function openDrawer() {
    sidebar.classList.remove('-translate-x-full');
    overlay.classList.remove('hidden');
    menuBtn.setAttribute('aria-expanded', 'true');
    document.body.classList.add('overflow-hidden');
  }

  function closeDrawer() {
    sidebar.classList.add('-translate-x-full');
    overlay.classList.add('hidden');
    menuBtn.setAttribute('aria-expanded', 'false');
    document.body.classList.remove('overflow-hidden');
  }

  function drawerOpen() {
    return !overlay.classList.contains('hidden');
  }

  function applyFilter(q) {
    var query = (q || '').trim().toLowerCase();
    toc.querySelectorAll('.toc-group').forEach(function (group) {
      var visible = 0;
      group.querySelectorAll('.toc-item').forEach(function (item) {
        var match = !query || item.dataset.title.indexOf(query) !== -1;
        item.hidden = !match;
        if (match) visible += 1;
      });
      group.hidden = visible === 0;
    });
  }

  function nextChapter(delta) {
    if (!current) return;
    var target = chapters[current.index + delta];
    if (target) loadChapter(target);
  }

  function isTypingTarget(el) {
    if (!el) return false;
    var tag = el.tagName;
    return tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT' || el.isContentEditable;
  }

  // Htmx fetches the markdown with swap "none"; marked renders the response.
  document.body.addEventListener('htmx:beforeRequest', function (e) {
    var el = e.detail.elt || (e.detail.requestConfig && e.detail.requestConfig.elt);
    var id = el && el.dataset && el.dataset.chapter;
    if (id && byId.has(id)) {
      pendingChapter = byId.get(id);
      awaitingChapter = true;
    } else {
      var path = e.detail.pathInfo && e.detail.pathInfo.requestPath;
      if (path) {
        var file = path.replace(/^chapters\//, '');
        if (byFile.has(file)) {
          pendingChapter = byFile.get(file);
          awaitingChapter = true;
        }
      }
    }
  });

  document.body.addEventListener('htmx:afterRequest', function (e) {
    if (!awaitingChapter) return;
    var xhr = e.detail.xhr;
    if (!xhr || xhr.status < 200 || xhr.status >= 300) return;
    var md = xhr.responseText || '';
    awaitingChapter = false;
    renderMarkdown(md);
    var ch = pendingChapter || current || chapters[0];
    setCurrent(ch);
  });

  document.body.addEventListener('htmx:responseError', showError);
  document.body.addEventListener('htmx:sendError', showError);

  // Keep anchors from navigating away; htmx handles the fetch.
  document.addEventListener('click', function (e) {
    var a = e.target.closest ? e.target.closest('a[hx-get]') : null;
    if (a) {
      if (window.htmx) e.preventDefault();
      if (a.closest('#toc') || a.closest('#pager')) closeDrawer();
    }
  });

  homeLink.addEventListener('click', function (e) {
    if (!window.htmx) return;
    e.preventDefault();
    loadChapter(chapters[0]);
  });

  menuBtn.addEventListener('click', function () {
    if (drawerOpen()) closeDrawer();
    else openDrawer();
  });
  closeBtn.addEventListener('click', closeDrawer);
  overlay.addEventListener('click', closeDrawer);
  filterInput.addEventListener('input', function () {
    applyFilter(filterInput.value);
  });

  document.addEventListener('keydown', function (e) {
    if (e.defaultPrevented || e.metaKey || e.ctrlKey || e.altKey) return;

    if (e.key === 'Escape' && drawerOpen()) {
      closeDrawer();
      return;
    }

    if (e.key === '/' && !isTypingTarget(e.target)) {
      e.preventDefault();
      if (window.matchMedia('(max-width: 767px)').matches) openDrawer();
      filterInput.focus();
      return;
    }

    if (drawerOpen() || isTypingTarget(e.target)) return;

    if (e.key === 'ArrowLeft') {
      e.preventDefault();
      nextChapter(-1);
    } else if (e.key === 'ArrowRight') {
      e.preventDefault();
      nextChapter(1);
    }
  });

  window.addEventListener('hashchange', function () {
    var id = (location.hash || '').replace(/^#/, '');
    var ch = byId.get(id);
    if (ch && (!current || ch.id !== current.id)) loadChapter(ch);
  });

  window.addEventListener('resize', function () {
    if (window.matchMedia('(min-width: 768px)').matches && drawerOpen()) {
      closeDrawer();
    }
  });

  buildToc();

  var initialId = (location.hash || '').replace(/^#/, '');
  var initial = byId.get(initialId) || chapters[0];
  loadChapter(initial);
})();
