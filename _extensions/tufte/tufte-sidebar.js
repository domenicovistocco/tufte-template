// tufte-sidebar.js — HTML books only (included by tufte-html.lua).
// Moves the sections of the current chapter from the page's table of
// contents (nav#TOC, kept hidden) into the sidebar, under the chapter that is
// open, and marks the section being read with aria-current="location".
(function () {
  function init() {
    var toc = document.querySelector("nav#TOC");
    var sidebar = document.getElementById("quarto-sidebar");
    if (!toc || !sidebar) return;                       // toc: false
    var list = toc.querySelector("ul");
    var chapter = sidebar.querySelector("a.sidebar-link.active");
    if (!list || !chapter) return;
    var item = chapter.closest("li.sidebar-item") || chapter.parentNode;

    // On a page whose chapter title is a heading of the page (the first page
    // of the book), the table of contents starts with the chapter itself:
    // drop that entry and keep its sections, if any
    function words(el) {
      var c = el.cloneNode(true);
      Array.prototype.forEach.call(
        c.querySelectorAll(".chapter-number, .header-section-number"),
        function (n) { n.remove(); });
      return c.textContent.replace(/\s+/g, " ").trim().toLowerCase();
    }
    var name = words(chapter);
    Array.prototype.slice.call(list.children).forEach(function (li) {
      var a = li.querySelector(":scope > a");
      if (a && words(a) === name) {
        var sub = li.querySelector(":scope > ul");
        if (sub) {
          Array.prototype.slice.call(sub.children).forEach(function (child) {
            list.insertBefore(child, li);
          });
        }
        li.remove();
      }
    });
    if (!list.querySelector("a")) return;               // no sections

    // Quarto may rewrite the hrefs when the page loads: find the target from
    // the part after "#" of the full address, as written or percent-decoded
    // (ids with accented letters)
    function target(link) {
      var hash = "";
      try {
        hash = new URL(link.href, window.location.href).hash;
      } catch (e) {
        hash = link.getAttribute("href") || "";
      }
      var id = hash.replace(/^#/, "");
      if (!id) return null;
      var el = document.getElementById(id);
      if (!el) {
        try { el = document.getElementById(decodeURIComponent(id)); } catch (e) {}
      }
      return el;
    }

    // move the list (nav#TOC stays in the page, empty and hidden)
    var title = toc.querySelector("#toc-title");
    list.classList.add("tufte-sidebar-sections");
    list.setAttribute("aria-label", title ? title.textContent.trim() : "Sections");
    item.appendChild(list);

    var links = Array.prototype.slice.call(list.querySelectorAll("a"));
    var targets = links.map(target);

    // the section being read: the last one whose top is above a line at a
    // quarter of the window; the last one when the page is scrolled to the end
    var current = -1;
    // a section chosen with a click, or with the address (#...), stays marked
    // while it is on screen, until the reader scrolls: near the end of a
    // short page it may not reach the top of the window
    var chosen = -1;
    function idOf(el) { return el ? el.id : null; }
    function chooseFromHash() {
      var h = window.location.hash.replace(/^#/, "");
      if (!h) return;
      try { h = decodeURIComponent(h); } catch (e) {}
      for (var i = 0; i < targets.length; i++) {
        if (idOf(targets[i]) === h) { chosen = i; return; }
      }
    }
    links.forEach(function (a, i) {
      a.addEventListener("click", function () {
        chosen = i;
        current = -2;
        // on narrow screens the sidebar is a menu over the page: close it,
        // as happens when a chapter is chosen
        if (sidebar.classList.contains("show") && window.bootstrap && window.bootstrap.Collapse) {
          window.bootstrap.Collapse.getOrCreateInstance(sidebar, { toggle: false }).hide();
        }
      });
    });
    ["wheel", "touchmove", "keydown"].forEach(function (type) {
      window.addEventListener(type, function () { chosen = -1; }, { passive: true });
    });
    window.addEventListener("hashchange", function () { chooseFromHash(); update(); });
    chooseFromHash();

    function update() {
      var line = window.innerHeight * 0.25;
      var found = -1;
      for (var i = 0; i < targets.length; i++) {
        if (targets[i] && targets[i].getBoundingClientRect().top <= line) found = i;
      }
      var end = window.innerHeight + window.scrollY >= document.documentElement.scrollHeight - 2;
      if (end) {
        for (var j = targets.length - 1; j >= 0; j--) {
          if (targets[j]) { found = j; break; }
        }
      }
      if (chosen >= 0 && targets[chosen]) {
        var top = targets[chosen].getBoundingClientRect().top;
        if (top > -10 && top < window.innerHeight) found = chosen;
      }
      if (found === current) return;
      current = found;
      links.forEach(function (a, k) {
        if (k === found) a.setAttribute("aria-current", "location");
        else a.removeAttribute("aria-current");
      });
    }
    var pending = false;
    function onScroll() {
      if (pending) return;
      pending = true;
      window.requestAnimationFrame(function () { pending = false; update(); });
    }
    window.addEventListener("scroll", onScroll, { passive: true });
    window.addEventListener("resize", onScroll);
    update();

    // keep the open chapter visible in the sidebar, scrolling only the
    // sidebar (not the page)
    var box = chapter.closest(".overflow-auto, .sidebar-menu-container") || sidebar;
    var r = chapter.getBoundingClientRect();
    var b = box.getBoundingClientRect();
    if (r.top < b.top || r.bottom > b.bottom) {
      box.scrollTop += r.top - b.top - b.height / 4;
    }
  }
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();
