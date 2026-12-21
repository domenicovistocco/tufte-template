// Margin notes inside a div with its own class (a box, a frame...).
//
// Quarto turns a div that holds a margin note into a full-width grid, so
// borders and backgrounds of the div span the whole window. tufte.css keeps
// such divs (marked .tufte-boxed by tufte-html.lua) in the text column; this
// script then places their notes in the margin column, level with the
// paragraph they belong to, like the other notes. On narrow screens, where
// Quarto has no margin column, the notes stay under their paragraph.
(function () {
  function outermost(el) {
    var box = el.closest(".tufte-boxed");
    var up;
    while (box && (up = box.parentElement && box.parentElement.closest(".tufte-boxed"))) box = up;
    return box;
  }

  // Quarto's grid classes are not needed any more; removing them also keeps
  // CSS written against them (.mybox.page-columns ...) from applying.
  function ungrid() {
    document.querySelectorAll(".tufte-boxed").forEach(function (box) {
      [box].concat(Array.prototype.slice.call(box.querySelectorAll(".page-columns")))
        .forEach(function (el) { el.classList.remove("page-columns", "page-full"); });
    });
  }

  function place() {
    var main = document.querySelector("main") || document.body;
    var notes = Array.prototype.slice.call(
      document.querySelectorAll(".tufte-boxed .column-margin"));
    if (!notes.length) return;
    notes.forEach(function (n) {
      n.style.position = ""; n.style.left = ""; n.style.top = ""; n.style.width = "";
    });
    // where Quarto puts margin content: an empty margin element as probe
    var probe = document.createElement("div");
    probe.className = "column-margin";
    probe.style.cssText = "visibility:hidden;height:0;margin:0;padding:0";
    main.appendChild(probe);
    var col = probe.getBoundingClientRect();
    main.removeChild(probe);
    var last = new Map();
    notes.forEach(function (n) {
      var box = outermost(n);
      if (!box) return;
      var b = box.getBoundingClientRect();
      if (col.width === 0 || col.left < b.right) return;   // no margin column
      var anchor = n.previousElementSibling || n.parentElement;
      // absolute positions count from inside the box's border
      var top = anchor.getBoundingClientRect().top - b.top - box.clientTop;
      var prev = last.get(box);
      if (prev !== undefined && top < prev) top = prev;
      n.style.position = "absolute";
      n.style.left = (col.left - b.left - box.clientLeft) + "px";
      n.style.width = col.width + "px";
      n.style.top = top + "px";
      last.set(box, top + n.getBoundingClientRect().height + 8);
    });
  }

  var queued = false;
  function schedule() {
    if (queued) return;
    queued = true;
    window.requestAnimationFrame(function () { queued = false; place(); });
  }
  function start() { ungrid(); place(); }
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", start);
  else start();
  window.addEventListener("load", place);
  window.addEventListener("resize", schedule);
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(place);
})();
