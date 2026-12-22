// code-width: wide in HTML, with tufte-widecode.css (and code-wide-blocks).
// Sets the width of wide code to 80 characters of the code font, keeps each
// block inside the margin column, and moves a block down when a margin note
// placed above it reaches lower than its top (the same rule as in the PDF).
(function () {
  var WIDE = "#quarto-document-content .code-copy-outer-scaffold, " +
    "#quarto-document-content div.sourceCode, " +
    "#quarto-document-content .cell-output:not(.cell-output-display), " +
    "#quarto-document-content pre:not(:is(div.sourceCode, .cell-output) pre), " +
    "#quarto-document-content .exercise-cell";
  // code-wide-blocks: more blocks with the same width (set by tufte-html.lua)
  (window.tufteCodeWideBlocks || []).forEach(function (sel) {
    WIDE += ", #quarto-document-content :is(" + sel + ")";
  });
  var NARROW = ".callout, .column-margin, .aside, figure, .quarto-float, " +
    ".cell-output-display, .column-page, .column-page-right, .column-screen, " +
    ".column-body-outset, .tufte-wideblock";
  var CHARS = 80;
  var wide = window.matchMedia("screen and (min-width: 992px)");

  // Code inside a framed container (a border on the right, or a background
  // of its own, such as a quiz box) stays inside it, like code in a callout;
  // a container with only a rule on the left (a side line) lets it out.
  function framed(el, main) {
    for (var a = el.parentElement; a && a !== main; a = a.parentElement) {
      var cs = getComputedStyle(a);
      if (cs.borderRightStyle !== "none" && parseFloat(cs.borderRightWidth) > 0) return true;
      var bg = cs.backgroundColor;
      if (bg && bg !== "transparent" && !/rgba\(.*,\s*0\)$/.test(bg)) return true;
    }
    return false;
  }

  function keepNarrow(list, main) {
    return list.filter(function (el) {
      if (framed(el, main)) {
        el.style.width = "auto";
        el.style.maxWidth = "100%";
        el.dataset.tufteNarrow = "1";
        return false;
      }
      return true;
    });
  }

  function items() {
    return Array.prototype.filter.call(document.querySelectorAll(WIDE), function (el) {
      if (el.matches("div.sourceCode") && el.parentElement.matches(".code-copy-outer-scaffold")) return false;
      return !(el.parentElement && el.parentElement.closest(NARROW));
    });
  }

  // width of CHARS characters of code, with the padding of a code block
  function measure(main) {
    var pre = document.createElement("pre");
    var span = document.createElement("span");
    span.textContent = new Array(CHARS + 1).join("0");
    pre.appendChild(span);
    pre.style.cssText = "position:absolute;visibility:hidden;left:0;top:0;width:auto;white-space:pre";
    main.appendChild(pre);
    var cs = getComputedStyle(pre);
    var w = span.getBoundingClientRect().width + parseFloat(cs.paddingLeft) + parseFloat(cs.paddingRight) + 2;
    main.removeChild(pre);
    document.documentElement.style.setProperty("--tufte-code-wide", Math.ceil(w) + "px");
  }

  function bottomOf(note) {
    var range = document.createRange();
    range.selectNodeContents(note);
    var r = range.getBoundingClientRect();
    return r.height > 0 ? r : note.getBoundingClientRect();
  }

  function place() {
    var main = document.getElementById("quarto-document-content");
    if (!main) return;
    var list = items();
    list.forEach(function (el) {
      if (el.dataset.tufteWide) { el.style.marginTop = ""; el.style.maxWidth = ""; }
      if (el.dataset.tufteNarrow) { el.style.width = ""; delete el.dataset.tufteNarrow; }
      el.dataset.tufteWide = "1";
    });
    if (!wide.matches) return;
    list = keepNarrow(list, main);
    measure(main);
    // right edge of the margin column
    var probe = document.createElement("div");
    probe.className = "column-margin";
    probe.style.cssText = "visibility:hidden;height:0;margin:0;padding:0";
    main.appendChild(probe);
    var col = probe.getBoundingClientRect();
    main.removeChild(probe);
    if (col.width === 0) return;
    var notes = Array.prototype.filter.call(
      document.querySelectorAll(".column-margin, .aside"),
      function (n) { return !n.closest(WIDE) && !(n.parentElement && n.parentElement.closest(".column-margin, .aside")); });
    list.forEach(function (el) {
      var r = el.getBoundingClientRect();
      if (r.width === 0) return;
      if (r.right > col.right) el.style.maxWidth = Math.max(col.right - r.left, 0) + "px";
      for (var pass = 0; pass < 3; pass++) {
        r = el.getBoundingClientRect();
        var push = 0;
        notes.forEach(function (n) {
          var b = bottomOf(n);
          if (b.height === 0 || b.left >= r.right || b.right <= r.left) return;
          if (b.top < r.top && b.bottom + 8 > r.top) push = Math.max(push, b.bottom + 8 - r.top);
        });
        if (push < 1) break;
        el.style.marginTop = (parseFloat(getComputedStyle(el).marginTop) + push) + "px";
      }
    });
  }

  var queued = false;
  function schedule() {
    if (queued) return;
    queued = true;
    window.requestAnimationFrame(function () { queued = false; place(); });
  }
  function start() {
    schedule();
    // quarto-live fills its exercises later: place again when they change size
    if (window.ResizeObserver) {
      var ro = new ResizeObserver(schedule);
      document.querySelectorAll(".exercise-cell").forEach(function (e) { ro.observe(e); });
    }
  }
  // framed code is put back at once, before the page is first shown
  if (wide.matches) {
    var m = document.getElementById("quarto-document-content");
    if (m) keepNarrow(items(), m);
  }
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", start);
  else start();
  window.addEventListener("load", schedule);
  window.addEventListener("resize", schedule);
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(schedule);
})();
