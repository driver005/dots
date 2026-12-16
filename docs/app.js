(function () {
  'use strict';

  var chapters = window.BOOK_CHAPTERS || [];
  var quizzes = window.BOOK_QUIZZES || {};
  var games = window.BOOK_GAMES || {};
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
  var activeGame = null;

  var STORAGE_KEY = 'emacs-keys-book-progress-v2';
  var LEGACY_KEY = 'emacs-keys-book-progress-v1';
  var state = { quiz: {}, game: {} };

  try {
    var raw = JSON.parse(localStorage.getItem(STORAGE_KEY) || 'null');
    if (raw && typeof raw === 'object') {
      state.quiz = raw.quiz || {};
      state.game = raw.game || {};
    } else {
      var legacy = JSON.parse(localStorage.getItem(LEGACY_KEY) || '{}') || {};
      state.quiz = legacy;
    }
  } catch (e) {
    state = { quiz: {}, game: {} };
  }

  function isQuizDone(id) {
    return !!state.quiz[id];
  }

  function isGameDone(id) {
    return !!state.game[id];
  }

  function hasGame(id) {
    return !!(games[id] && games[id].length);
  }

  function isComplete(id) {
    return isQuizDone(id) && (!hasGame(id) || isGameDone(id));
  }

  function saveProgress() {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
    } catch (e) {}
  }

  function completedCount() {
    return chapters.filter(function (c) { return isComplete(c.id); }).length;
  }

  function pad2(n) {
    return String(n).padStart(2, '0');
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

  function markQuizDone(id) {
    if (state.quiz[id]) return;
    state.quiz[id] = true;
    saveProgress();
    refreshProgress();
  }

  function markGameDone(id) {
    if (state.game[id]) return;
    state.game[id] = true;
    saveProgress();
    refreshProgress();
  }

  function refreshProgress() {
    updateCompletion();
    if (current) buildPager(current);
    refreshGateText();
  }

  function refreshGateText() {
    if (!current) return;
    var both = isComplete(current.id);
    var quizDone = isQuizDone(current.id);
    var gameDone = isGameDone(current.id);
    var quizSection = document.getElementById('quiz');
    var gameSection = document.getElementById('game');
    var quizIntro = content.querySelector('.quiz-intro');
    var gameIntro = content.querySelector('.game-intro');
    if (quizSection) quizSection.classList.toggle('is-cleared', quizDone);
    if (gameSection) gameSection.classList.toggle('is-cleared', gameDone);
    if (quizIntro) {
      if (both) quizIntro.textContent = 'Cleared. Next chapter unlocked.';
      else if (quizDone) quizIntro.textContent = hasGame(current.id) ? 'Quiz cleared. Clear the key run to continue.' : 'Quiz cleared.';
      else quizIntro.textContent = 'Clear every question to unlock the next chapter.';
    }
    if (gameIntro) {
      if (both) gameIntro.textContent = 'Cleared. Next chapter unlocked.';
      else if (gameDone) gameIntro.textContent = 'Run cleared. Clear the quiz to continue.';
      else gameIntro.textContent = 'Jump across every gap using the target keybinding.';
    }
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
      locked.setAttribute('aria-label', 'Next chapter locked. Finish the check and key run first.');
      var label = document.createElement('span');
      label.className = 'pager-label';
      label.textContent = 'Next · locked';
      var title = document.createElement('span');
      title.className = 'pager-title';
      title.textContent = next.title;
      locked.appendChild(label);
      locked.appendChild(title);
      locked.addEventListener('click', goToGate);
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
      if (active) a.setAttribute('aria-current', 'page');
      else a.removeAttribute('aria-current');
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

  function stopActiveGame() {
    if (activeGame && activeGame.stop) activeGame.stop();
    activeGame = null;
  }

  function loadChapter(ch) {
    if (!ch) return;
    stopActiveGame();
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
      goToGate();
      srStatus.textContent = 'Finish the check and key run to unlock the next chapter.';
      return;
    }
    var target = chapters[current.index + delta];
    if (target) loadChapter(target);
  }

  function goToGate() {
    var quiz = document.getElementById('quiz');
    var game = document.getElementById('game');
    if (current && !isQuizDone(current.id) && quiz) {
      quiz.scrollIntoView({ behavior: 'smooth', block: 'start' });
      var first = quiz.querySelector('.quiz-opt:not([disabled])');
      if (first) first.focus({ preventScroll: true });
      return;
    }
    if (current && hasGame(current.id) && !isGameDone(current.id) && game) {
      game.scrollIntoView({ behavior: 'smooth', block: 'start' });
      var stage = game.querySelector('.game-stage');
      if (stage) stage.focus({ preventScroll: true });
      return;
    }
    if (quiz) quiz.scrollIntoView({ behavior: 'smooth', block: 'start' });
  }

  function isTypingTarget(el) {
    if (!el) return false;
    var tag = el.tagName;
    return tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT' || el.isContentEditable;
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

    var list = document.createElement('ol');
    list.className = 'quiz-list';

    var solved = new Array(qs.length).fill(false);
    var quizDone = isQuizDone(ch.id);

    function refresh() {
      var n = solved.filter(Boolean).length;
      status.textContent = quizDone ? 'Completed' : n + ' / ' + qs.length + ' cleared';
      if (n === qs.length && !quizDone) {
        quizDone = true;
        section.classList.add('is-cleared');
        markQuizDone(ch.id);
      }
      refreshGateText();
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

      var questionSolved = quizDone;
      if (quizDone) solved[qi] = true;

      q.options.forEach(function (opt, oi) {
        var btn = document.createElement('button');
        btn.type = 'button';
        btn.className = 'quiz-opt';
        btn.dataset.option = String(oi);
        var c = document.createElement('code');
        c.textContent = opt;
        btn.appendChild(c);

        if (quizDone) {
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
    if (quizDone) section.classList.add('is-cleared');
    refresh();
  }

  function makeEl(tag, cls, text) {
    var el = document.createElement(tag);
    if (cls) el.className = cls;
    if (text !== undefined) el.textContent = text;
    return el;
  }

  function renderGame(ch) {
    stopActiveGame();
    var old = document.getElementById('game');
    if (old) old.remove();
    var targets = games[ch.id];
    if (!targets || !targets.length) return;

    var section = makeEl('section', 'game');
    section.id = 'game';

    var head = makeEl('div', 'game-head');
    head.appendChild(makeEl('p', 'diagram-title', 'Key run'));
    var status = makeEl('p', 'game-status');
    head.appendChild(status);

    var intro = makeEl('p', 'game-intro');

    var hud = makeEl('div', 'game-hud');
    hud.appendChild(makeEl('span', 'game-target-label', 'Target'));
    var keyBtn = document.createElement('button');
    keyBtn.type = 'button';
    keyBtn.className = 'game-keycap';
    keyBtn.setAttribute('aria-label', 'Current keybinding. Click to jump.');
    var keyCode = document.createElement('code');
    var keySmall = makeEl('small', '', 'type or tap');
    keyBtn.appendChild(keyCode);
    keyBtn.appendChild(keySmall);
    hud.appendChild(keyBtn);

    var hint = makeEl('p', 'game-hint');
    var feedback = makeEl('p', 'game-feedback');
    feedback.setAttribute('aria-live', 'polite');

    var stage = makeEl('div', 'game-stage');
    stage.tabIndex = 0;
    stage.setAttribute('role', 'application');
    stage.setAttribute('aria-label', 'Key run. Click the field, then type the target keybinding.');
    var canvas = document.createElement('canvas');
    canvas.className = 'game-canvas';
    var focusHint = makeEl('p', 'game-focus-hint', 'Click here, then type the keybinding');
    stage.appendChild(canvas);
    stage.appendChild(focusHint);

    var progress = makeEl('div', 'game-progress');
    var progressBar = document.createElement('span');
    progress.setAttribute('aria-hidden', 'true');
    progress.appendChild(progressBar);

    section.appendChild(head);
    section.appendChild(intro);
    section.appendChild(hud);
    section.appendChild(hint);
    section.appendChild(feedback);
    section.appendChild(progress);
    section.appendChild(stage);
    content.appendChild(section);

    var total = targets.length;
    var index = isGameDone(ch.id) ? total : 0;
    var completed = index >= total;
    var typed = [];
    var jumping = null;
    var particles = [];
    var stopped = false;
    var loopTimer = null;
    var wrongTimer = null;
    var lastTs = 0;
    var W = 360;
    var H = 220;
    var camera = 0;
    var ctx = canvas.getContext('2d');
    var DPR = window.devicePixelRatio || 1;

    var PW = 88;
    var GAP = 32;
    var CELL = PW + GAP;

    function platformX(k) {
      return k * CELL;
    }

    function platformY() {
      return H - 46;
    }

    function platformCenter(k) {
      return platformX(k) + PW / 2;
    }

    function resizeCanvas() {
      var rect = canvas.getBoundingClientRect();
      W = Math.max(260, Math.round(rect.width || 320));
      H = 220;
      canvas.width = Math.round(W * DPR);
      canvas.height = Math.round(H * DPR);
      ctx.setTransform(DPR, 0, 0, DPR, 0, 0);
    }

    function updateHud() {
      if (completed) {
        keyCode.textContent = 'Cleared';
        keySmall.textContent = total + ' keys';
        keyBtn.disabled = true;
        status.textContent = 'Cleared';
        hint.textContent = 'All keybindings collected.';
        feedback.textContent = '';
        progressBar.style.width = '100%';
        return;
      }
      var t = targets[index];
      keyCode.textContent = t.key;
      keySmall.textContent = 'type or tap';
      keyBtn.disabled = !!jumping;
      status.textContent = index + ' / ' + total + ' jumps';
      hint.textContent = t.hint || '';
      if (!section.classList.contains('is-wrong')) {
        feedback.textContent = typed.length ? 'Typed: ' + typed.join(' ') : '';
      }
      progressBar.style.width = (total ? Math.round((index / total) * 100) : 0) + '%';
    }

    function spawnParticles(x, y, count, colors) {
      for (var i = 0; i < count; i++) {
        particles.push({
          x: x + (Math.random() - 0.5) * 16,
          y: y + (Math.random() - 0.5) * 10,
          vx: (Math.random() - 0.5) * 90,
          vy: -30 - Math.random() * 90,
          life: 0.45 + Math.random() * 0.35,
          age: 0,
          size: 2 + Math.random() * 3,
          color: colors[Math.floor(Math.random() * colors.length)]
        });
      }
    }

    function flashWrong() {
      section.classList.add('is-wrong');
      feedback.textContent = 'Not quite. Try again.';
      if (wrongTimer) clearTimeout(wrongTimer);
      wrongTimer = setTimeout(function () {
        section.classList.remove('is-wrong');
        if (!stopped) {
          if (typed.length) feedback.textContent = 'Typed: ' + typed.join(' ');
          else feedback.textContent = '';
        }
      }, 380);
    }

    function startJump() {
      if (completed || jumping) return;
      var from = index;
      var to = index + 1;
      jumping = { t: 0, dur: 270, from: from, to: to };
      typed = [];
      keyBtn.disabled = true;
      feedback.textContent = '';
      spawnParticles(platformCenter(from) - camera, platformY() - 14, 6, ['#d8cfbf', '#ece4d5', '#a8432b']);
      updateHud();
    }

    function finishJump() {
      var to = jumping.to;
      jumping = null;
      index = to;
      if (index >= total) {
        completed = true;
        section.classList.add('is-cleared');
        spawnParticles(platformCenter(total) - camera, platformY() - 40, 26, ['#a8432b', '#3f6b4f', '#d8b25f', '#ece4d5']);
        markGameDone(ch.id);
        updateHud();
        refreshGateText();
      } else {
        updateHud();
      }
    }

    function tokenFromEvent(e) {
      var key = e.key;
      var named = false;
      if (key === ' ' || e.code === 'Space') {
        key = 'SPC';
        named = true;
      } else if (key === 'Enter') {
        key = 'RET';
        named = true;
      } else if (key === 'Tab') {
        key = 'TAB';
        named = true;
      } else if (key === 'Escape') {
        key = 'ESC';
        named = true;
      } else if (key === 'Backspace') {
        key = 'DEL';
        named = true;
      } else if (key === 'ArrowUp') {
        key = '<up>';
        named = true;
      } else if (key === 'ArrowDown') {
        key = '<down>';
        named = true;
      } else if (key === 'ArrowLeft' || key === 'ArrowRight' || key === 'Shift' ||
                 key === 'Control' || key === 'Alt' || key === 'Meta' ||
                 key === 'CapsLock' || key === 'Dead' || key === 'Process') {
        return null;
      }
      var mods = '';
      if (e.ctrlKey) mods += 'C-';
      if (e.metaKey) mods += 'M-';
      if (e.shiftKey && named) mods += 'S-';
      return mods + key;
    }

    function onStageKeydown(e) {
      e.stopPropagation();
      var special = e.key === ' ' || e.key === 'Tab' || e.key === 'Enter' ||
        e.key === 'Backspace' || e.key === 'Escape' ||
        e.key === 'ArrowUp' || e.key === 'ArrowDown' ||
        e.key === 'ArrowLeft' || e.key === 'ArrowRight' ||
        e.ctrlKey || e.metaKey;
      if (special) e.preventDefault();
      if (completed || jumping) return;
      var tok = tokenFromEvent(e);
      if (!tok) return;
      var target = targets[index].key.split(' ');
      typed.push(tok);
      var good = true;
      for (var i = 0; i < typed.length; i++) {
        if (typed[i] !== target[i]) {
          good = false;
          break;
        }
      }
      if (!good) {
        typed = [];
        if (tok === target[0]) typed = [tok];
        updateHud();
        flashWrong();
        return;
      }
      if (typed.length === target.length) {
        startJump();
      } else {
        updateHud();
      }
    }

    function onStageFocus() {
      stage.classList.add('is-focused');
    }

    function onStageBlur() {
      stage.classList.remove('is-focused');
      typed = [];
      updateHud();
    }

    function onResize() {
      resizeCanvas();
    }

    keyBtn.addEventListener('click', function () {
      startJump();
    });
    stage.addEventListener('click', function () {
      stage.focus();
    });
    stage.addEventListener('keydown', onStageKeydown);
    stage.addEventListener('focus', onStageFocus);
    stage.addEventListener('blur', onStageBlur);
    window.addEventListener('resize', onResize);

    function drawRoundedRect(x, y, w, h, r) {
      ctx.beginPath();
      ctx.moveTo(x + r, y);
      ctx.lineTo(x + w - r, y);
      ctx.quadraticCurveTo(x + w, y, x + w, y + r);
      ctx.lineTo(x + w, y + h - r);
      ctx.quadraticCurveTo(x + w, y + h, x + w - r, y + h);
      ctx.lineTo(x + r, y + h);
      ctx.quadraticCurveTo(x, y + h, x, y + h - r);
      ctx.lineTo(x, y + r);
      ctx.quadraticCurveTo(x, y, x + r, y);
      ctx.closePath();
    }

    function draw(ts) {
      ctx.clearRect(0, 0, W, H);
      ctx.fillStyle = '#faf6ee';
      ctx.fillRect(0, 0, W, H);

      // Quiet parallax hills.
      var hillShift = -(camera * 0.18) % 220;
      ctx.fillStyle = '#eee7da';
      for (var hx = hillShift - 220; hx < W + 220; hx += 220) {
        ctx.beginPath();
        ctx.ellipse(hx + 80, platformY() + 46, 110, 62, 0, Math.PI, 0, false);
        ctx.fill();
        ctx.beginPath();
        ctx.ellipse(hx + 190, platformY() + 52, 90, 48, 0, Math.PI, 0, false);
        ctx.fill();
      }

      // Determine player world x.
      var py = platformY();
      var playerWorldX;
      var jumpLift = 0;
      var rotation = 0;
      if (jumping) {
        var ease = jumping.t;
        var fromX = platformCenter(jumping.from);
        var toX = platformCenter(jumping.to);
        playerWorldX = fromX + (toX - fromX) * ease;
        jumpLift = Math.sin(Math.PI * ease) * 62;
        rotation = Math.sin(Math.PI * ease) * 0.16;
      } else {
        playerWorldX = platformCenter(index);
      }
      var targetCam = playerWorldX - W * 0.34;
      camera += (targetCam - camera) * 0.18;
      if (Math.abs(camera - targetCam) < 0.2) camera = targetCam;

      // Platforms.
      var firstK = Math.max(0, Math.floor((camera - 60) / CELL) - 1);
      var lastK = Math.min(total, Math.ceil((camera + W + 60) / CELL) + 1);
      for (var k = firstK; k <= lastK; k++) {
        var sx = platformX(k) - camera;
        var blockH = 34;
        ctx.fillStyle = '#e7dfd0';
        drawRoundedRect(sx, py, PW, blockH, 6);
        ctx.fill();
        ctx.strokeStyle = 'rgba(33,31,27,0.35)';
        ctx.lineWidth = 1;
        ctx.stroke();
        ctx.fillStyle = '#faf6ee';
        ctx.fillRect(sx + 6, py + 3, PW - 12, 3);
        if (k === total) {
          // Goal flag.
          ctx.strokeStyle = '#211f1b';
          ctx.lineWidth = 1.5;
          ctx.beginPath();
          ctx.moveTo(sx + PW - 16, py);
          ctx.lineTo(sx + PW - 16, py - 44);
          ctx.stroke();
          ctx.fillStyle = '#a8432b';
          ctx.beginPath();
          ctx.moveTo(sx + PW - 16, py - 44);
          ctx.lineTo(sx + PW - 38, py - 36);
          ctx.lineTo(sx + PW - 16, py - 28);
          ctx.closePath();
          ctx.fill();
        }
      }

      // Floating key token on the next platform.
      if (!completed) {
        var nextK = index + 1;
        var tx = platformCenter(nextK) - camera;
        var bob = Math.sin(ts * 0.005) * 4;
        var ty = py - 52 + bob;
        ctx.save();
        ctx.translate(tx, ty);
        ctx.shadowColor = 'rgba(168,67,43,0.18)';
        ctx.shadowBlur = 8;
        ctx.fillStyle = '#fffdf8';
        drawRoundedRect(-12, -11, 24, 22, 5);
        ctx.fill();
        ctx.shadowBlur = 0;
        ctx.strokeStyle = 'rgba(168,67,43,0.55)';
        ctx.lineWidth = 1.2;
        ctx.stroke();
        ctx.fillStyle = '#a8432b';
        ctx.font = '600 10px ui-monospace, SFMono-Regular, Menlo, monospace';
        ctx.textAlign = 'center';
        ctx.textBaseline = 'middle';
        ctx.fillText('KEY', 0, 1);
        ctx.restore();
      }

      // Player keycap character.
      var px = playerWorldX - camera;
      var feetY = py - 2 - jumpLift;
      var bodyW = 28;
      var bodyH = 24;
      var bodyY = feetY - bodyH;
      // ground shadow
      if (!jumping) {
        ctx.fillStyle = 'rgba(33,31,27,0.10)';
        ctx.beginPath();
        ctx.ellipse(px, py + 2, 15, 4, 0, 0, Math.PI * 2);
        ctx.fill();
      }
      ctx.save();
      ctx.translate(px, bodyY + bodyH / 2);
      ctx.rotate(rotation);

      // little running legs
      if (!jumping) {
        var legPhase = Math.sin(ts * 0.012);
        ctx.strokeStyle = '#7c2d1b';
        ctx.lineWidth = 2;
        ctx.lineCap = 'round';
        ctx.beginPath();
        ctx.moveTo(-7, bodyH / 2 - 1);
        ctx.lineTo(-7 + legPhase * 4, bodyH / 2 + 5);
        ctx.moveTo(7, bodyH / 2 - 1);
        ctx.lineTo(7 - legPhase * 4, bodyH / 2 + 5);
        ctx.stroke();
      }

      ctx.fillStyle = '#a8432b';
      drawRoundedRect(-bodyW / 2, -bodyH / 2, bodyW, bodyH, 6);
      ctx.fill();
      ctx.strokeStyle = '#7c2d1b';
      ctx.lineWidth = 1.3;
      ctx.stroke();
      // keycap face
      ctx.fillStyle = '#fffdf8';
      ctx.beginPath();
      ctx.arc(-5, -2, 2.2, 0, Math.PI * 2);
      ctx.arc(5, -2, 2.2, 0, Math.PI * 2);
      ctx.fill();
      ctx.fillStyle = '#211f1b';
      ctx.beginPath();
      ctx.arc(-5, -2, 1, 0, Math.PI * 2);
      ctx.arc(5, -2, 1, 0, Math.PI * 2);
      ctx.fill();
      ctx.restore();

      // Particles.
      particles.forEach(function (p) {
        ctx.globalAlpha = Math.max(0, 1 - p.age / p.life);
        ctx.fillStyle = p.color;
        ctx.fillRect(p.x, p.y, p.size, p.size);
      });
      ctx.globalAlpha = 1;
    }

    function frame(ts) {
      if (stopped || !document.body.contains(canvas)) {
        stop();
        return;
      }
      if (!lastTs) lastTs = ts;
      var dt = Math.min(40, ts - lastTs);
      lastTs = ts;

      if (jumping) {
        jumping.t += dt / jumping.dur;
        if (jumping.t >= 1) {
          jumping.t = 1;
          draw(ts);
          finishJump();
        }
      }
      particles = particles.filter(function (p) {
        p.age += dt / 1000;
        p.x += p.vx * dt / 1000;
        p.y += p.vy * dt / 1000;
        p.vy += 240 * dt / 1000;
        return p.age < p.life;
      });

      draw(ts);
      if (!stopped) loopTimer = setTimeout(function () { frame(nowMs()); }, 16);
    }

    function nowMs() {
      return (window.performance && performance.now) ? performance.now() : Date.now();
    }

    function stop() {
      if (stopped) return;
      stopped = true;
      if (loopTimer) clearTimeout(loopTimer);
      if (wrongTimer) clearTimeout(wrongTimer);
      window.removeEventListener('resize', onResize);
    }

    activeGame = { stop: stop };
    resizeCanvas();
    updateHud();
    refreshGateText();
    loopTimer = setTimeout(function () { frame(nowMs()); }, 16);
  }

  // Htmx lifecycle: raw markdown arrives, then marked renders it.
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
    renderGame(ch);
    refreshGateText();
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
