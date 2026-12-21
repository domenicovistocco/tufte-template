// Layout state shared by the helpers below
#let tufte-twoside = state("tufte-twoside", false)   // media: print
#let tufte-appendix = state("tufte-appendix", false)
#let tufte-margin-extra = 2.5in                       // right margin - left margin

// Lowest point reached on the current page by the margin notes called
// before this point (see `note` in definitions.typ), or none.
#let tufte-note-bottom() = {
  let page = here().page()
  let bottom = none
  for m in query(selector(<tufte-note-anchor>).before(here())) {
    if m.location().page() == page {
      let y = m.location().position().y + m.value
      if bottom == none or y > bottom { bottom = y }
    }
  }
  bottom
}

// Content spanning text column and margin. In two-sided (print) layout the
// margin is on the outside, so on even pages the block grows to the left.
// A margin note placed just before would be covered by the block: the block
// then starts below the note.
#let wideblock(content, above: auto, below: auto) = {
  // An empty block marks where the wide block would start; if a margin note
  // placed before on the same page reaches lower, the block moves down
  // below it, to the next page if there is no room left. The marker does
  // not move with the block, so this decision is stable.
  context {
    block(height: 0pt, width: 0pt, above: above, below: 0pt)
    let bottom = tufte-note-bottom()
    if bottom != none and bottom > here().position().y {
      v(bottom - here().position().y + 6pt)
    }
  }
  // the side of the margin is that of the page where the block starts
  context {
    if tufte-twoside.get() and calc.even(here().page()) {
      block(above: 0pt, below: below,
        pad(left: -tufte-margin-extra, block(width: 100%, content)))
    } else {
      block(width: 100% + tufte-margin-extra, above: 0pt, below: below, content)
    }
  }
}

// Wide code (`code-width: wide`, see tufte-code.lua). Each line is a wide
// block of its own, so that a block of code split across pages stays on the
// outside of every page in print layout; together the lines look like an
// ordinary code block.
#let tufte-widecode(body) = {
  show raw.where(block: true): it => context {
    let half = par.leading / 2
    let n = it.lines.len()
    for (i, line) in it.lines.enumerate() {
      let first = i == 0
      let last = i == n - 1
      wideblock(
        above: if first { auto } else { 0pt },
        below: if last { auto } else { 0pt },
        block(
          width: 100%,
          breakable: false,
          fill: luma(230),
          radius: (
            top: if first { 2pt } else { 0pt },
            bottom: if last { 2pt } else { 0pt },
          ),
          inset: (
            x: 8pt,
            top: if first { 8pt } else { half },
            bottom: if last { 8pt } else { half },
          ),
          align(left, [#box(width: 0pt, hide[X])#line]),
        ),
      )
    }
  }
  body
}

// Fixed strings, chosen by `lang` (falls back to English).
// To add a language, add an entry with the same keys.
#let tufte-strings = (
  en: (
    figure: "Figure",
    code: "Code",
    draft: "Draft document",
    watermark: "DRAFT",
    distribution: "Distribution limited to",
    page: "Page",
    references: "References",
    chapter: "Chapter",
    part: "Part",
    appendix: "Appendix",
    appendices: "Appendices",
    contents: "Contents",
  ),
  it: (
    figure: "Figura",
    code: "Codice",
    draft: "Documento in bozza",
    watermark: "BOZZA",
    distribution: "Distribuzione riservata a",
    page: "Pagina",
    references: "Bibliografia",
    chapter: "Capitolo",
    part: "Parte",
    appendix: "Appendice",
    appendices: "Appendici",
    contents: "Indice",
  ),
)
#let tufte-term(lang, key) = {
  let code = lower(lang.split("-").at(0))
  tufte-strings.at(code, default: tufte-strings.en).at(key)
}

// ---------------------------------------------------------------- books
// Parts: a level-1 heading marked with <tufte-part-heading>; the chapter
// show rule turns it into a part page. Used by tufte-book.lua.
#let tufte-part(title) = [#heading(level: 1, numbering: none, title) <tufte-part-heading>]
// Divider page before the appendices: like a part, without "Part N"
#let tufte-appendices-part(title) = [#heading(level: 1, numbering: none, title) <tufte-appendices-heading>]

// Appendices: chapters numbered A, B, C... Used by tufte-book.lua.
#let tufte-appendices(body) = {
  tufte-appendix.update(true)
  counter(heading).update(0)
  set heading(numbering: (..n) => numbering("A.1", ..n))
  body
}

// Pages where a chapter or part opens, and blank pages left before them
#let tufte-is-opener(p) = query(<tufte-opener>).any(m => m.location().page() == p)
#let tufte-is-blank(p) = (
  tufte-twoside.get()
    and query(<tufte-opener>).any(m => m.location().page() == p + 1)
    and query(<tufte-break>).any(m => m.location().page() == p - 1)
)
// Front matter (before the first numbered chapter or part) uses roman numerals
#let tufte-page-label(loc) = {
  let main = query(<tufte-mainmatter>)
  let n = counter(page).at(loc).first()
  // the page where the main matter starts is page 1 (its counter is reset
  // just after the heading that opens it)
  if main.len() > 0 and loc.page() == main.first().location().page() { n = 1 }
  if main.len() > 0 and loc.page() < main.first().location().page() {
    numbering("i", n)
  } else {
    numbering("1", n)
  }
}

#let tufte(
  title: none,
  subtitle: none,
  shorttitle: none,
  document-number: none,
  authors: none,
  date: datetime.today(),
  abstract: none,
  publisher: none,
  abstract-title: none,
  margin: (left: 1in, right: 3.5in, y: 1.5in),
  paper: "us-letter",
  lang: "en",
  region: "US",
  // Default fonts, used when the document sets no mainfont / codefont /
  // sansfont. A font set in the document replaces the whole list.
  // Libertinus Serif is bundled with Typst, so it is always available.
  font: ("Lucida Bright", "Libertinus Serif"),
  fontsize: 11pt,
  codefont: ("Lucida Console", "Menlo", "DejaVu Sans Mono"),
  sansfont: ("Gill Sans MT", "Gill Sans", "TeX Gyre Heros", "Noto Sans"),
  sectionnumbering: none,
  toc: false,
  toc_title: none,
  toc_depth: none,
  toc_indent: 1.5em,
  draft: false,
  footer-content: none,
  distribution: none,
  book: false,
  media: "screen",
  code-width: "text",
  code-size: auto,
  doc,
) = {
  let twoside = media == "print"
  tufte-twoside.update(twoside)

  // Page margins: in print layout the wide margin is always on the outside
  let page-margin = if twoside {
    (
      inside: margin.at("left", default: 1in),
      outside: margin.at("right", default: 3.5in),
      top: margin.at("top", default: 1.5in),
      bottom: margin.at("bottom", default: 1.5in),
    )
  } else { margin }

  // Header/footer/title blocks span text and margin, towards the outside
  let outer-block(body) = context {
    if twoside and calc.even(here().page()) {
      pad(left: -tufte-margin-extra, block(width: 100%, body))
    } else {
      block(width: 100% + tufte-margin-extra, body)
    }
  }

  // Document metadata
  if authors != none {
    set document(
      title: title,
      author: authors.map(author => to-string(author.name)),
    )
  } else {
    set document(title: title)
  }

  // footer-content: one value for every page, or two values
  // (first page, following pages)
  let footer-list = if footer-content == none { () }
    else if type(footer-content) == array { footer-content }
    else { (footer-content,) }
  let footer-first = footer-list.at(0, default: none)
  let footer-other = footer-list.at(1, default: footer-first)

  // Just a suttle lightness to decrease the harsh contrast
  set text(fill: luma(30))

  // Books: figures, tables, listings and equations numbered by chapter (1.1, A.1)
  let by-chapter(pattern-main, pattern-app) = n => context {
    let pattern = if tufte-appendix.get() { pattern-app } else { pattern-main }
    numbering(pattern, counter(heading).get().first(), n)
  }


  // Tables and figures
  show figure: set figure.caption(separator: [.#h(0.5em)])
  show figure.caption: set align(left)
  show figure.caption: set text(font: sansfont)

  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set figure(numbering: if book { by-chapter("1.1", "A.1") } else { "I" })
  show figure.where(kind: "quarto-float-tbl"): set figure.caption(position: top)
  show figure.where(kind: "quarto-float-tbl"): set figure(numbering: if book { by-chapter("1.1", "A.1") } else { "I" })
  // long tables may break across pages (the caption stays with the table)
  show figure.caption.where(position: top): it => block(sticky: true, it)
  show figure.where(kind: "quarto-float-tbl"): set block(breakable: true)
  show figure.where(kind: table): set block(breakable: true)

  show figure.where(kind: image): set figure(
    supplement: tufte-term(lang, "figure"),
    numbering: "1",
  )
  show figure.where(kind: "quarto-float-fig"): set figure(
    supplement: tufte-term(lang, "figure"),
    numbering: if book { by-chapter("1.1", "A.1") } else { "1" },
  )

  show figure.where(kind: raw): set figure.caption(position: top)
  show figure.where(kind: raw): set figure(supplement: tufte-term(lang, "code"), numbering: "1")
  show raw: set text(font: codefont, size: 10pt)
  // code blocks: `code-size`; 9pt when the code is wide, 10pt otherwise
  show raw.where(block: true): set text(size: if code-size != auto { code-size } else if code-width == "wide" { 9pt } else { 10pt })

  // Equations
  set math.equation(numbering: if book { n => context {
    let pattern = if tufte-appendix.get() { "(A.1)" } else { "(1.1)" }
    numbering(pattern, counter(heading).get().first(), n)
  } } else { "(1)" })
  show math.equation: set block(spacing: 0.65em)

  show link: underline

  // Lists
  set enum(
    indent: 1em,
    body-indent: 1em,
  )
  show enum: set par(justify: false)
  set list(
    indent: 1em,
    body-indent: 1em,
  )
  show list: set par(justify: false)

  // Headings
  set heading(numbering: sectionnumbering)
  show heading.where(level: 1): it => {
    if not book {
      v(2em, weak: true)
      text(size: 14pt, weight: "bold", it)
      v(1em, weak: true)
    } else {
      // Books: every chapter (and part) opens a new page, on the right in print
      let is-numbered-part = it.has("label") and it.label == <tufte-part-heading>
      let is-part = is-numbered-part or (it.has("label") and it.label == <tufte-appendices-heading>)
      [#metadata("break") <tufte-break>]
      pagebreak(weak: true, to: if twoside { "odd" } else { none })
      [#metadata("opener") <tufte-opener>]
      if is-part or it.numbering != none {
        // first part or numbered chapter: main matter starts, pages restart at 1
        context {
          if query(selector(<tufte-mainmatter>).before(here(), inclusive: false)).len() == 0 {
            [#metadata("main") <tufte-mainmatter>]
            counter(page).update(1)
          }
        }
      }
      set par(first-line-indent: 0pt, justify: false)
      if is-part {
        v(2.2in)
        if is-numbered-part {
          counter("tufte-part").step()
          context {
            let n = counter("tufte-part").get().first()
            text(font: sansfont, size: 11pt, tracking: 0.1em,
              upper(tufte-term(lang, "part") + " " + numbering("I", n)))
          }
        }
        v(0.8em)
        text(size: 30pt, style: "italic", hyphenate: false, it.body)
      } else {
        // sidenotes are numbered from 1 in every chapter, as in Tufte's books
        counter("notecounter").update(0)
        v(0.9in)
        if it.numbering != none {
          context {
            let app = tufte-appendix.get()
            let n = counter(heading).get().first()
            text(font: sansfont, size: 11pt, tracking: 0.1em, upper(
              tufte-term(lang, if app { "appendix" } else { "chapter" }) + " "
                + numbering(if app { "A" } else { "1" }, n)))
          }
          v(0.6em)
        }
        block(text(size: 26pt, style: "italic", hyphenate: false, it.body))
        v(2.2em)
      }
    }
  }

  show heading.where(level: 2): it => {
    v(1.3em, weak: true)
    text(size: 13pt, weight: "regular", style: "italic", it)
    v(1em, weak: true)
  }

  show heading.where(level: 3): it => {
    v(1em, weak: true)
    text(size: fontsize, style: "italic", weight: "thin", it)
    v(0.65em, weak: true)
  }

  // show heading: it => {
  //   if it.level <= 3 {
  //     it
  //   } else { }
  // }

  // Page setup
  let running-title = if shorttitle != none { shorttitle } else { title }
  set page(
    paper: paper,
    margin: page-margin,
    header: context {
      set text(font: sansfont)
      let p = here().page()
      let even = twoside and calc.even(p)
      if book {
        // books: no header on opening pages and blank pages; otherwise the
        // chapter title (screen), or book title on the left page and chapter
        // title on the right page (print)
        if not (tufte-is-opener(p) or tufte-is-blank(p)) {
          let chapters = query(heading.where(level: 1).before(here()))
          let chapter = if chapters.len() > 0 { chapters.last().body } else { none }
          outer-block({
            if even {
              if running-title != none { upper(running-title) }
              h(1fr)
            } else {
              h(1fr)
              if chapter != none { upper(chapter) }
            }
          })
        }
      } else {
        outer-block({
          if counter(page).get().first() > 1 {
            if even {
              if shorttitle != none { upper(shorttitle) } else { upper(title) }
              h(1fr)
              if document-number != none { document-number }
            } else {
              if document-number != none {
                document-number
              }
              h(1fr)
              if shorttitle != none {
                upper(shorttitle)
              } else {
                upper(title)
              }
            }
            if publisher != none {
              linebreak()
              if not even { h(1fr) }
              upper(publisher)
            }
          }
        })
      }
    },
    footer: context {
      set text(font: sansfont, size: 8pt)
      let p = here().page()
      let even = twoside and calc.even(p)
      if book {
        if not tufte-is-blank(p) {
          outer-block({
            if footer-other != none {
              footer-other
              linebreak()
            }
          if draft [
            #tufte-term(lang, "draft"), #date.
          ]
          if distribution != none [
            #tufte-term(lang, "distribution") #distribution.
          ]
            linebreak()
            let label = tufte-page-label(here())
            if even { label } else { h(1fr); label }
          })
        }
      } else {
        outer-block({
          if counter(page).get().first() == 1 {
            if footer-first != none {
              footer-first
              linebreak()
            }
          if draft [
            #tufte-term(lang, "draft"), #date.
          ]
          if distribution != none [
            #tufte-term(lang, "distribution") #distribution.
          ]
          } else {
            if footer-other != none {
              footer-other
              linebreak()
            }
          if draft [
            #tufte-term(lang, "draft"), #date.
          ]
          if distribution != none [
            #tufte-term(lang, "distribution") #distribution.
          ]
            linebreak()
            [#tufte-term(lang, "page") #counter(page).display()]
          }
        })
      }
    },
    background: if draft {
      rotate(
        45deg,
        text(font: sansfont, size: 200pt, fill: rgb("FFEEEE"))[#tufte-term(lang, "watermark")],
      )
    },
  )

  set par(
    // justify: true,
    leading: 0.65em,
    spacing: 0.65em,
    first-line-indent: 1em
  )


  // Books: title page, then the table of contents on a page of its own
  if book {
    page(header: none, footer: none, {
      set par(first-line-indent: 0pt, justify: false)
      set text(font: sansfont, hyphenate: false)
      v(1.2in)
      outer-block({
        if title != none { text(size: 30pt, upper(title)) }
        if subtitle != none {
          v(0.4em)
          text(size: 13pt, upper(subtitle))
        }
        if authors != none {
          v(2.5em)
          for author in authors {
            text(size: 12pt, upper(author.name))
            linebreak()
          }
        }
      })
      v(1fr)
      outer-block({
        if publisher != none { upper(publisher); linebreak() }
        if date != none { upper(date) }
        if document-number != none { linebreak(); document-number }
      })
    })
    if twoside { page(header: none, footer: none, []) }
    if abstract != none {
      page(header: none, footer: none, {
        set par(first-line-indent: 0pt)
        v(1.2in)
        set text(font: sansfont)
        abstract
      })
      if twoside { page(header: none, footer: none, []) }
    }
    {
      set par(first-line-indent: 0pt, justify: false)
      v(0.9in)
      text(font: font, size: 26pt, style: "italic",
        if toc_title != none { toc_title } else { tufte-term(lang, "contents") })
      v(2em)
      set text(font: sansfont)
      show underline: it => it.body
      show outline.entry: it => {
        let loc = it.element.location()
        let entry = link(loc, it.indented(it.prefix(), {
          it.body()
          box(width: 1fr, it.fill)
          h(0.5em)
          tufte-page-label(loc)
        }))
        if it.level == 1 {
          v(0.9em, weak: true)
          strong(entry)
        } else { entry }
      }
      outline(title: none, indent: 1.5em, depth: if toc_depth != none { toc_depth } else { 2 })
    }
  } else {
    // frontmatter
    if title != none {
      wideblock({
        set text(
          hyphenate: false,
          size: 20pt,
          font: sansfont,
        )
        set par(
          justify: false,
          leading: 0.2em,
          first-line-indent: 0pt,
        )
        upper(title)
        set text(size: fontsize)
        v(-0.65em)
        upper(subtitle)
      })
    }

    if authors != none {
      wideblock({
        set text(font: sansfont, size: fontsize)
        v(1em)
        for i in range(calc.ceil(authors.len() / 3)) {
          let end = calc.min((i + 1) * 3, authors.len())
          let is-last = authors.len() == end
          let slice = authors.slice(i * 3, end)
          grid(
            columns: slice.len() * (1fr,),
            gutter: fontsize,
            ..slice.map(author => align(
              left,
              {
                upper(author.name)
                if "university" in author [
                  \ #author.university
                ]
                if "email" in author [
                  \ #to-string(author.email)
                ]
              },
            ))
          )

          if not is-last {
            v(16pt, weak: true)
          }
        }
      })
    }

    if date != none {
      // like title and authors, in the sans-serif font (it used Typst's
      // default font, outside the font lists)
      text(font: sansfont, {
        upper(date)
        linebreak()
        if document-number != none {
          document-number
        }
      })
    }

    if abstract != none {
      wideblock({
        set text(font: sansfont)
        set par(hanging-indent: 3em)
        h(3em)
        abstract
      })
    }

    if toc {
      wideblock({
        v(1em)
        set text(font: sansfont)
        outline(indent: 1em, title: none, depth: 2)
      })
    }
  }

  // Finish setting up sidenotes
  set-page-properties()
  if twoside {
    // notes on the outside margin of each page
    set-margin-note-defaults(
      stroke: none,
      side: auto,
      // drafting puts left-page notes against the paper edge; a constant
      // offset moves every note 0.85in to the right, and the inside margin
      // is reduced by the same amount so that right-page notes stay where
      // they are. Nothing depends on the page, so the layout converges.
      margin-outside: 2.35in,
      margin-inside: 0.5in,
      page-offset-x: 0.85in,
    )
  } else {
    set-margin-note-defaults(
      stroke: none,
      side: right,
      margin-right: 2.35in,
      margin-left: 1.35in,
    )
  }

  // Body text
  set text(
    lang: lang,
    region: region,
    font: font,
    style: "normal",
    weight: "regular",
    hyphenate: true,
    size: fontsize,
  )

  show cite.where(form: "prose"): notecite

  doc

}

#set table(
  inset: 6pt,
  stroke: none,
)

$if(book)$
// Books: equations, callouts and sub-figures numbered by chapter (1.1, A.1)
#let tufte-chapter-pattern(main, app) = {
  if state("tufte-appendix", false).get() { app } else { main }
}
#let equation-numbering = n => numbering(
  tufte-chapter-pattern("(1.1)", "(A.1)"), counter(heading).get().first(), n)
#let callout-numbering = n => numbering(
  tufte-chapter-pattern("1.1", "A.1"), counter(heading).get().first(), n)
#let subfloat-numbering(n-super, subfloat-idx) = numbering(
  tufte-chapter-pattern("1.1a", "A.1a"), counter(heading).get().first(), n-super, subfloat-idx)
$endif$
