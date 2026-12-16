(function () {
  'use strict';

  var chapters = window.BOOK_CHAPTERS || [];
  var quizzes = window.BOOK_QUIZZES || {};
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

  var STORAGE_KEY = 'emacs-keys-book-progress-v1';
  var completed = {};
  try {
    completed = JSON.parse(localStorage.getItem(STORAGE_KEY) || '{}') || {};
  } catch (e) {
    completed = {};
  }

  function isComplete(id) {
    return !!completed[id];
  }

  function saveProgress() {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(completed));
    } catch (e) {}
  }

  function completedCount() {
    return chapters.filter(function (c) { return isComplete(c.id); }).length;
  }

  function updateCompletion() {
    chapters.forEach(function (c) {
      var a = toc.querySelector('.toc-link[data-chapter="' + c.id + '"]');
      if (!a) return;
      var done = isComplete(c.id);
      a.classList.toggle('is-complete', done);
      if (done) a.setAttribute('aria-label', c.title + ', completed');
      else a.removeAttribute('aria-label');
    });
    var prog = document.getElementById('tocProgress');
    if (prog) prog.textContent = completedCount() + ' of ' + chapters.length + ' done';
  }

  function markComplete(id) {
    if (completed[id]) return;
    completed[id] = true;
    saveProgress();
    updateCompletion();
    if (current) buildPager(current);
  }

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

        var check = document.createElement('span');
        check.className = 'toc-check';
        check.innerHTML = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12l4 4 10-10"/></svg>';

        a.appendChild(num);
        a.appendChild(title);
        a.appendChild(check);
        li.appendChild(a);
        list.appendChild(li);
      });

      wrap.appendChild(list);
      toc.appendChild(wrap);
    });

    if (window.htmx) htmx.process(toc);
    updateCompletion();
  }

  function renderQuiz(ch) {
    var old = document.getElementById('quiz');
    if (old) old.remove();
    var qs = quizzes[ch.id];
    if (!qs || !qs.length) return;

    var section = document.createElement('section');
    section.id = 'quiz';
    section.className = 'quiz';

    var head = document.createElement('div');
    head.className = 'quiz-head';
    var label = document.createElement('p');
    label.className = 'diagram-title';
    label.textContent = 'Check yourself';
    var status = document.createElement('p');
    status.className = 'quiz-status';
    head.appendChild(label);
    head.appendChild(status);

    var intro = document.createElement('p');
    intro.className = 'quiz-intro';
    intro.textContent = 'Clear every question to unlock the next chapter.';

    var list = document.createElement('ol');
    list.className = 'quiz-list';

    var solved = new Array(qs.length).fill(false);
    var already = isComplete(ch.id);

    function refresh() {
      var n = solved.filter(Boolean).length;
      status.textContent = already ? 'Completed' : n + ' / ' + qs.length + ' cleared';
      if (n === qs.length && !already) {
        already = true;
        section.classList.add('is-cleared');
        intro.textContent = 'Cleared. Next chapter unlocked.';
        markComplete(ch.id);
      } else if (already) {
        section.classList.add('is-cleared');
        intro.textContent = 'Completed. You can continue.';
      }
    }

    qs.forEach(function (q, qi) {
      var li = document.createElement('li');
      li.className = 'quiz-q';

      var prompt = document.createElement('p');
      prompt.className = 'quiz-prompt';
      prompt.textContent = q.q;
      li.appendChild(prompt);

      var opts = document.createElement('div');
      opts.className = 'quiz-options';

      var fb = document.createElement('p');
      fb.className = 'quiz-feedback';
      fb.setAttribute('aria-live', 'polite');

      var questionSolved = already;
      if (already) solved[qi] = true;

      q.options.forEach(function (opt, oi) {
        var btn = document.createElement('button');
        btn.type = 'button';
        btn.className = 'quiz-opt';
        btn.dataset.option = String(oi);
        var c = document.createElement('code');
        c.textContent = opt;
        btn.appendChild(c);

        if (already) {
          if (oi === q.answer) btn.classList.add('is-correct');
          btn.disabled = true;
        } else {
          btn.addEventListener('click', function () {
            if (questionSolved) return;
            if (oi === q.answer) {
              questionSolved = true;
              solved[qi] = true;
              opts.querySelectorAll('.quiz-opt').forEach(function (b) {
                b.disabled = true;
                b.classList.remove('is-wrong');
              });
              btn.classList.add('is-correct');
              fb.textContent = 'Correct.';
              li.classList.add('is-correct');
              refresh();
            } else {
              btn.classList.add('is-wrong');
              btn.disabled = true;
              fb.textContent = 'Not quite. Try another.';
            }
          });
        }
        opts.appendChild(btn);
      });

      li.appendChild(opts);
      li.appendChild(fb);
      list.appendChild(li);
    });

    section.appendChild(head);
    section.appendChild(intro);
    section.appendChild(list);
    content.appendChild(section);
    refresh();
  }

  function goToQuiz() {
    var q = document.getElementById('quiz');
    if (!q) return;
    q.scrollIntoView({ behavior: 'smooth', block: 'start' });
    var first = q.querySelector('.quiz-opt:not([disabled])');
    if (first) first.focus({ preventScroll: true });
  }

  function renderMarkdown(md) {
    var html = marked.parse(md);
    content.innerHTML = html;

    content.querySelectorAll('table').forEach(function (table) {
      var first = table.querySelector('th');
      if (first && first.textContent.trim() === 'Meow') table.classList.add('ref-table');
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
    if (next && isComplete(ch.id)) {
      pager.appendChild(makePagerLink(next, 'next'));
    } else if (next) {
      var locked = document.createElement('button');
      locked.type = 'button';
      locked.className = 'pager-link next is-locked';
      locked.setAttribute('aria-label', 'Next chapter locked. Finish the check first.');
      var label = document.createElement('span');
      label.className = 'pager-label';
      label.textContent = 'Next · locked';
      var title = document.createElement('span');
      title.className = 'pager-title';
      title.textContent = next.title;
      locked.appendChild(label);
      locked.appendChild(title);
      locked.addEventListener('click', goToQuiz);
      pager.appendChild(locked);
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
    if (delta > 0 && !isComplete(current.id)) {
      goToQuiz();
      srStatus.textContent = 'Finish the check to unlock the next chapter.';
      return;
    }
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
    renderQuiz(ch);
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
