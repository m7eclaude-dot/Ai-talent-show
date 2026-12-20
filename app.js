    (function () {
      document.documentElement.classList.add('js');
      var faqSchema = {"@context":"https://schema.org","@type":"FAQPage","mainEntity":[{"@type":"Question","name":"Does Arena require a hosted account or API key?","acceptedAnswer":{"@type":"Answer","text":"Arena is a skill and set of agent presets for OpenCode. It uses the model/provider configuration already available to your OpenCode environment; this repository does not operate a hosted judging service."}},{"@type":"Question","name":"Does every task use all eleven agents?","acceptedAnswer":{"@type":"Answer","text":"No. A standard run uses five workers and three judges. Three researchers are added only for landing-page or design-choice tasks."}},{"@type":"Question","name":"Can I see the losing candidates?","acceptedAnswer":{"@type":"Answer","text":"Yes. Candidate folders and judge reports are retained under the run directory. By default, Arena delivers the winner rather than merging runner-up work."}},{"@type":"Question","name":"Are the scores objective?","acceptedAnswer":{"@type":"Answer","text":"No. The rubric and evidence requirements make comparisons more inspectable, not perfectly objective. Treat close scores as a signal to review the work, not as scientific precision."}},{"@type":"Question","name":"How do I uninstall?","acceptedAnswer":{"@type":"Answer","text":"Follow UNINSTALL.md in the repository. It lists the installed skill, command, and agent preset files for PowerShell and bash."}}]};
      var ld = document.createElement('script');
      ld.type = 'application/ld+json';
      ld.textContent = JSON.stringify(faqSchema);
      document.head.appendChild(ld);
      var codeSchema = {"@context":"https://schema.org","@type":"SoftwareSourceCode","name":"Arena","alternateName":"OpenCode Talent Show","description":"An OpenCode skill that runs five isolated candidate agents and three independent judges, then delivers the highest-scoring result.","url":"https://m7eclaude-dot.github.io/opencode-talent-show/","image":"https://m7eclaude-dot.github.io/opencode-talent-show/og-image.png","codeRepository":"https://github.com/m7eclaude-dot/opencode-talent-show","author":{"@type":"Person","name":"m7eclaude-dot","url":"https://github.com/m7eclaude-dot"},"keywords":"OpenCode, OpenCode skill, multi-agent, AI agents, LLM judge, agent evaluation, best-of-n, AI coding agent, slash command","programmingLanguage":["Markdown","HTML","JavaScript","PowerShell","Bash"],"license":"https://opensource.org/licenses/MIT","version":"1.0.0"};
      var ld2 = document.createElement('script');
      ld2.type = 'application/ld+json';
      ld2.textContent = JSON.stringify(codeSchema);
      document.head.appendChild(ld2);
      var scorecard = document.getElementById('scorecard');
      if (scorecard) {
        var rows = [['01', 'candidate-1', '92.6', '9.26', true], ['02', 'candidate-2', '92.3', '9.23', false], ['03', 'candidate-5', '91.6', '9.16', false], ['04', 'candidate-3', '91.1', '9.11', false], ['05', 'candidate-4', '85.4', '8.54', false]];
        scorecard.innerHTML = '<div class="terminal-top"><span class="lights" aria-hidden="true"><i></i><i></i><i></i></span><span>arena / results.md</span><span>sample run · 7c31</span></div>'
          + '<div class="terminal-prompt">$ /arena <span>Remake the Arena landing page.</span></div>'
          + '<div class="score-head"><span>Rank / candidate</span><span>Mean score</span></div>'
          + rows.map(function (r) {
              return '<div class="score-row' + (r[4] ? ' winner' : '') + '"><span class="rank">' + r[0] + '</span><div><span class="score-name">' + r[1] + '</span><div class="bar"><i style="width:' + r[2] + '%"></i></div></div><span class="score-value">' + r[3] + '</span></div>';
            }).join('')
          + '<div class="terminal-foot"><span>3 judges · weighted mean</span><span style="color:var(--lime)">✓ winner selected</span></div>';
      }
      var footer = document.getElementById('site-footer');
      if (footer) {
        footer.innerHTML = '<div class="wrap footer-inner"><span>© 2026 m7eclaude-dot · Arena · MIT default license</span>'
          + '<nav class="footer-links" aria-label="Footer links">'
          + '<a href="https://github.com/m7eclaude-dot/opencode-talent-show">GitHub</a>'
          + '<a href="https://github.com/m7eclaude-dot/opencode-talent-show/blob/main/README.md">Documentation</a>'
          + '<a href="https://github.com/m7eclaude-dot/opencode-talent-show/blob/main/LICENSES.md">License options</a>'
          + '<a href="https://github.com/m7eclaude-dot/opencode-talent-show/blob/main/CONTRIBUTING.md">Contribute</a>'
          + '<a href="https://x.com/intent/post?text=Arena%3A%205%20isolated%20agents%20build%2C%203%20judges%20score%20with%20evidence%2C%201%20winner%20ships.%20An%20OpenCode%20skill.&amp;url=https%3A%2F%2Fm7eclaude-dot.github.io%2Fopencode-talent-show%2F" target="_blank" rel="noopener noreferrer">Share on X ↗</a>'
          + '</nav></div>';
      }
      var cmds = {
        'hero-sh-command': ['curl', '-fsSL', 'https://m7eclaude-dot.github.io/opencode-talent-show/install.sh', '|', 'bash'].join(' '),
        'sh-command': ['curl', '-fsSL', 'https://m7eclaude-dot.github.io/opencode-talent-show/install.sh', '|', 'bash'].join(' '),
        'ps-command': ['irm', 'https://m7eclaude-dot.github.io/opencode-talent-show/install.ps1', '|', 'iex'].join(' ')
      };
      Object.keys(cmds).forEach(function (id) {
        var el = document.getElementById(id);
        if (el) el.textContent = cmds[id];
      });
      var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
      var revealItems = document.querySelectorAll('.section-head, .feature, .phase, .rubric, .results-layout, .install-card, .detail, .faq, .final-cta, .callout, .table-scroll');
      revealItems.forEach(function (el, i) {
        el.setAttribute('data-reveal', '');
        var group = el.parentElement ? Array.prototype.indexOf.call(el.parentElement.children, el) : 0;
        el.style.setProperty('--reveal-delay', Math.min(group, 4) * 70 + 'ms');
      });
      if (reduceMotion || !('IntersectionObserver' in window)) {
        revealItems.forEach(function (el) { el.classList.add('is-visible'); });
      } else {
        var revealer = new IntersectionObserver(function (entries) {
          entries.forEach(function (entry) {
            if (!entry.isIntersecting) return;
            entry.target.classList.add('is-visible');
            revealer.unobserve(entry.target);
          });
        }, { threshold: 0.12, rootMargin: '0px 0px -8% 0px' });
        revealItems.forEach(function (el) { revealer.observe(el); });
      }
      var counters = document.querySelectorAll('.hero-stat b');
      if (counters.length && !reduceMotion && window.requestAnimationFrame) {
        counters.forEach(function (el) {
          var target = parseInt(el.textContent, 10) || 0;
          var start = null;
          var tick = function (now) {
            if (start === null) start = now;
            var p = Math.min((now - start) / 700, 1);
            var eased = 1 - Math.pow(1 - p, 3);
            el.textContent = String(Math.round(target * eased)).padStart(2, '0');
            if (p < 1) window.requestAnimationFrame(tick);
          };
          el.textContent = '00';
          window.requestAnimationFrame(tick);
        });
      }
      var toggle = document.querySelector('.menu-toggle');
      var nav = document.getElementById('site-nav');
      if (toggle && nav) {
        toggle.addEventListener('click', function () {
          var open = toggle.getAttribute('aria-expanded') === 'true';
          toggle.setAttribute('aria-expanded', String(!open));
          nav.classList.toggle('open', !open);
        });
        nav.addEventListener('click', function (event) {
          if (event.target.closest('a')) {
            toggle.setAttribute('aria-expanded', 'false');
            nav.classList.remove('open');
          }
        });
        document.addEventListener('keydown', function (event) {
          if (event.key === 'Escape') {
            toggle.setAttribute('aria-expanded', 'false');
            nav.classList.remove('open');
            toggle.focus();
          }
        });
      }
      document.querySelectorAll('[data-copy]').forEach(function (button) {
        button.addEventListener('click', function () {
          var target = document.getElementById(button.getAttribute('data-copy'));
          if (!target) return;
          var value = target.textContent.trim();
          function copied() {
            var old = button.textContent;
            button.textContent = 'Copied';
            button.setAttribute('aria-label', 'Command copied to clipboard');
            window.setTimeout(function () { button.textContent = old; }, 1600);
          }
          if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(value).then(copied).catch(function () {
              button.textContent = 'Select command';
              var range = document.createRange();
              range.selectNodeContents(target);
              var selection = window.getSelection();
              selection.removeAllRanges();
              selection.addRange(range);
              window.setTimeout(function () { button.textContent = 'Copy'; }, 1800);
            });
          } else {
            var range = document.createRange();
            range.selectNodeContents(target);
            var selection = window.getSelection();
            selection.removeAllRanges();
            selection.addRange(range);
            button.textContent = 'Selected';
            window.setTimeout(function () { button.textContent = 'Copy'; }, 1800);
          }
        });
      });
    })();
