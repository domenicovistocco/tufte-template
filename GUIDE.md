# The tufte template for Quarto
Domenico Vistocco
2026-12-13

> This is the Markdown version of the guide, as shown by GitHub. The same guide is also available as a [PDF](guide.pdf) and as a [web page](https://domenicovistocco.github.io/tufte-template/guide.html), where sidenotes and margin figures are shown in the margin.

# Overview

This template brings to Quarto the page design of Edward Tufte’s books[^1]: a comfortable column of text, a wide right margin where notes, references and small figures sit next to the text they belong to, and a restrained typography with sans-serif titles and captions.

The same `.qmd` file can be rendered in two formats:

- `tufte-typst`, a PDF typeset with Typst;
- `tufte-html`, a web page with the same layout.

The template is based on the Quarto extension by Christopher T. Kenny, which in turn adapts the Typst template `tufte-memo` by Noah Gula. This version adds the HTML format, Italian localisation, A4 paper support and a few fixes (see <a href="#sec-credits" class="quarto-xref">Section 10</a>).

The main features are:

- **sidenotes**, numbered or not, written with a simple span;
- **margin blocks**, for figures, tables or text that live in the margin;
- **wide blocks**, which span the text column and the margin together;
- **citations in the margin**, with the full bibliography at the end;
- **fixed strings in English or Italian**, chosen with `lang`;
- **a running header and footer**, with optional draft watermark.

For the original design, see any of Tufte’s books, such as Tufte (2001).

# Installation

## Requirements

You need [Quarto](https://quarto.org) 1.7.19 or later; the template has been tested with Quarto 1.8. Typst is bundled with Quarto, so nothing else has to be installed.

The first time you render a PDF, Typst downloads the `drafting` package Jessurun (2023) from Typst Universe, so you need an internet connection. The package is then cached on your computer.

## Starting a new document

To create a new folder with the template and two example documents, run in a terminal:

``` bash
quarto use template domenicovistocco/tufte-template
```

Quarto asks for the name of the folder and copies into it:

- the extension, in `_extensions/`;
- `template.qmd`, the English example, renamed after the folder;
- `template-it.qmd`, the Italian example;
- `bibliography.bib`, a sample bibliography.

## Adding the format to an existing project

If you already have a project and only want the formats, run inside the project folder:

``` bash
quarto add domenicovistocco/tufte-template
```

Then use `tufte-typst` and/or `tufte-html` in the `format` field of your documents (see <a href="#sec-quickstart" class="quarto-xref">Section 3</a>).

## Updating

To get the latest version of the extension:

``` bash
quarto update domenicovistocco/tufte-template
```

The extension lives in the `_extensions` folder of your project: commit it with your document, so that the document always renders with the version you used.

# Quick start

A minimal document looks like this:

``` markdown
---
title: My report
author: Jane Doe
date: today
format:
  tufte-typst: default
  tufte-html: default
functions:
  - note
  - wideblock
---

# Introduction

Some text with a sidenote.[This sits in the margin.]{.note}
```

The `functions` field is required for the PDF: it tells the `typst-function` filter that `.note` and `.wideblock` must become calls to the Typst functions with the same names. The HTML format does not need it, but it does no harm.

To render both formats:

``` bash
quarto render report.qmd
```

To render only one of them, or to preview the HTML while you write:

``` bash
quarto render report.qmd --to tufte-typst
quarto render report.qmd --to tufte-html
quarto preview report.qmd --to tufte-html
```

From RStudio or Positron, the **Render** button builds the first format listed in `format`.

# Document options

All options go in the YAML header of the document. The ones in <a href="#tbl-options" class="quarto-xref">Table 1</a> are specific to this template or behave in a special way; any other Quarto option for Typst or HTML can be used as usual.

<div id="tbl-options">

Table 1: Options of the template.

| Option | What it does | Example |
|----|----|----|
| `title`, `subtitle` | Title and subtitle, set in capitals. | `title: Annual report` |
| `shorttitle` | Short title for the running header (otherwise the title is used). | `shorttitle: Report 2026` |
| `author` | Authors, following [Quarto’s schema](https://quarto.org/docs/journals/authors.html). Name, first affiliation and email are shown, up to three per row. | see below |
| `date` | Date under the authors. `today` and `last-modified` work. | `date: today` |
| `date-format` | Format of the date. The default is `MMMM DD, YYYY`. | `date-format: "D MMMM YYYY"` |
| `abstract` | Abstract, set in sans-serif across the full width. |  |
| `document-number` | Reference number, shown in the header and under the date. | `document-number: TR-2026-04` |
| `publisher` | Second line of the running header. | `publisher: My Department` |
| `footer-content` | Footer text. With two values, the first is used on page one and the second on the other pages. | see <a href="#sec-footer" class="quarto-xref">Section 4.2</a> |
| `distribution` | Adds “Distribution limited to …” to the footer. | `distribution: project partners` |
| `draft` | Adds “Draft document” to the footer and a DRAFT watermark. | `draft: true` |
| `lang` | Language of the fixed strings: `en` (default) or `it`. | `lang: it` |
| `papersize` | Paper size of the PDF: `us-letter` (default) or `a4`. | `papersize: a4` |
| `toc` | Table of contents after the abstract. | `toc: true` |
| `number-sections` | Numbered section titles. | `number-sections: true` |
| `mainfont`, `sansfont`, `codefont` | Fonts for text, titles and notes, and code. | `mainfont: Georgia` |
| `fontsize` | Base font size. The default is 11pt. | `fontsize: 12pt` |
| `bibliography`, `csl` | Bibliography file and citation style. | `bibliography: refs.bib` |
| `reference-section-title` | Title of the bibliography (default “References”). | `reference-section-title: Sources` |

</div>

## Authors

Authors follow Quarto’s standard schema. For each author the template shows the name, the first affiliation and the email address:

``` yaml
author:
  - name: Jane Doe
    affiliations:
      - name: University of Somewhere
    email: jane@example.org
  - name: John Smith
    email: "github.com/jsmith"
```

The `email` field is printed as it is, so you can use it for any short contact line, such as a GitHub address.

## Header, footer and drafts

From page two onwards the PDF has a running header with the `document-number` on the left and the `shorttitle` (or the title) on the right, in capitals; `publisher` adds a second line. The footer contains, in order, `footer-content`, the draft notice, the distribution notice and, from page two, the page number.

`footer-content` and `distribution` accept plain text and Markdown:

``` yaml
footer-content: "Internal report — *do not cite*"
distribution: "members of the steering committee"
```

To use a different footer on the first page, give two values:

``` yaml
footer-content:
  - "First page: **confidential draft**"
  - "Following pages"
```

In HTML the header is shown above the title and the footer at the end of the page, followed by the draft watermark if `draft: true`.

# Writing in Tufte style

## Sidenotes

Sidenotes are the distinctive feature of Tufte’s books: short comments that sit in the margin, next to the line they refer to, instead of at the foot of the page.[^2] You write them as a span with the class `note`:

``` markdown
Some text.[This is a sidenote.]{.note}
```

Sidenotes are numbered automatically. To leave a note without a number,[^3] add `numbered: false` in the `arguments` attribute:

``` markdown
[An unnumbered note.]{.note arguments="numbered: false"}
```

In the PDF, notes that are close to each other are pushed down so that they do not overlap. When the result is not satisfactory, move a note up or down with `dy`, which takes any [Typst length](https://typst.app/docs/reference/layout/length/):

``` markdown
[A note moved down.]{.note arguments="dy: 1cm"}
[A note moved up, without number.]{.note arguments="dy: -2em, numbered: false"}
```

In HTML each note is aligned with the paragraph that contains it, and `dy` is ignored. On narrow screens, such as phones, the margin disappears and notes are shown below their paragraph.

## Sidenotes or footnotes?

Ordinary Markdown footnotes, `^[like this]`, still work.[^4] They go at the foot of the page in the PDF and at the end of the document in HTML, and they are numbered separately from sidenotes. Use sidenotes for remarks the reader should see while reading, and footnotes for material that can wait, such as long technical details.

## Margin blocks

A div with the class `note` puts any block content — a paragraph, a list, a table, a figure — in the margin:

``` markdown
::: {.note arguments="numbered: false"}
A longer remark, perhaps with a list:

- first point;
- second point.
:::
```

The most common use of margin blocks is for small figures (see <a href="#sec-figures" class="quarto-xref">Section 5.5</a>).

## Wide blocks

A div with the class `wideblock` spans the text column and the margin together. Use it for content that needs room — a large table, a wide figure, a long equation — or for a passage on a page without notes:

``` markdown
::: {.wideblock}
Content as wide as the text and the margin together.
:::
```

<a href="#tbl-options" class="quarto-xref">Table 1</a> above is an example of a table in a wide block.

## Figures

Figures can be placed in three ways. A normal figure stays in the text column; this is <a href="#fig-dot" class="quarto-xref">Figure 1</a>, written with Quarto’s usual syntax:

``` markdown
![A dot plot in the text column.](images/dot-plot.svg){#fig-dot width=60%}
```

<div id="fig-dot">

<img src="images/dot-plot.svg" style="width:60.0%" />

Figure 1: A dot plot in the text column.

</div>

A figure inside a `wideblock` spans the text and the margin, as <a href="#fig-wide" class="quarto-xref">Figure 2</a>:

``` markdown
::: {.wideblock}
![Small multiples across the full width.](images/small-multiples.svg){#fig-wide}
:::
```

<div id="fig-wide">

![](images/small-multiples.svg)

Figure 2: Small multiples across the full width: four series, with their maximum and minimum marked.

</div>

A figure inside a margin block sits in the margin, as <a href="#fig-margin" class="quarto-xref">Figure 3</a>. In the PDF its vertical position can be adjusted with `dy`:

> <div id="fig-margin">
>
> ![](images/dot-plot.svg)
>
> Figure 3: A figure in the margin.
>
> </div>

``` markdown
::: {.note arguments="numbered: false"}
![A figure in the margin.](images/dot-plot.svg){#fig-margin}
:::
```

Figures produced by code chunks work in the same way: put the chunk inside the div.

```` markdown
::: {.wideblock}
```{r}
#| label: fig-trend
#| fig-cap: "A wide plot made with R."
plot(cars)
```
:::
````

## Citations and bibliography

Citations use Quarto’s [usual syntax](https://quarto.org/docs/authoring/citations.html): `@Tufte2001` or `[@Tufte2001, p. 7]`. When a document has a `bibliography`, each citation also appears in the margin, next to the text, and the full list of references is printed at the end under the title “References” (or “Bibliografia” with `lang: it`).

The two formats show citations in slightly different ways:

- in the PDF, the text shows a number, such as \[1\], and the margin a short reference with author, year and title;
- in HTML, the text shows author and year, and the margin the full reference.

The style of the final bibliography can be changed with `csl`, pointing to any style from the [Zotero style repository](https://www.zotero.org/styles).

## Cross-references

Quarto cross-references work as usual. Figures are numbered 1, 2, 3; tables are numbered with Roman numerals (I, II, III), as in Tufte’s books; equations and sections are numbered when you give them a label:

``` markdown
See @fig-wide, @tbl-options, @eq-pythagoras and @sec-figures.
```

<span id="eq-pythagoras">$$
a^2 + b^2 = c^2
 \qquad(1)$$</span>

Section references, such as <a href="#sec-figures" class="quarto-xref">Section 5.5</a>, need `number-sections: true`.

## Tables, code, callouts and equations

Tables, code blocks, callouts and equations need no special syntax. Table captions are placed above the table and figure captions below, in sans-serif. Code blocks have a light grey background.

> [!TIP]
>
> ### A callout
>
> Callouts work in both formats. Keep them few: Tufte’s style relies on sidenotes rather than boxes.

## Raw Typst and HTML

You can insert raw code for one format only. Raw Typst is ignored in HTML and raw HTML is ignored in the PDF, so when you need both, write one block for each:

```` markdown
```{=typst}
#rect(width: 100%, height: 3cm)
```

```{=html}
<div style="width: 100%; height: 3cm; border: 1px solid;"></div>
```
````

# Language and paper size

The fixed strings of the template follow `lang`. English is the default; Italian is available with `lang: it`:

<div id="tbl-strings">

Table 2: Fixed strings in English and Italian.

| English                 | Italian (`lang: it`)      |
|-------------------------|---------------------------|
| Figure 1                | Figura 1                  |
| Table I                 | Tabella I                 |
| Code 1                  | Codice 1                  |
| Page 2                  | Pagina 2                  |
| Draft document          | Documento in bozza        |
| Distribution limited to | Distribuzione riservata a |
| DRAFT (watermark)       | BOZZA                     |
| References              | Bibliografia              |

</div>

`lang` also sets the hyphenation rules, the quotation marks and the names of the months. For dates in the Italian order, also set `date-format`; and for European paper, `papersize`:

``` yaml
lang: it
date-format: "D MMMM YYYY"
papersize: a4
```

The file `template-it.qmd` is a complete example in Italian.

To add another language, add an entry with the same keys to `tufte-strings` in `_extensions/tufte/typst-template.typ` (for the PDF) and to `strings` in `_extensions/tufte/tufte-html.lua` (for HTML). Other languages currently fall back to English.

# PDF and HTML: what is different

The two formats aim at the same result, but a page and a web page are different media. <a href="#tbl-differences" class="quarto-xref">Table 3</a> summarises what changes.

<div id="tbl-differences">

Table 3: Differences between the two formats.

| Element | PDF (Typst) | HTML |
|----|----|----|
| Sidenotes `[…]{.note}` | in the margin, numbered, position adjustable with `dy` | in the margin, numbered, aligned with their paragraph; below the paragraph on small screens |
| Footnotes `^[…]` | foot of the page | end of the document |
| Citations | number in the text, short reference in the margin | author and year in the text, full reference in the margin |
| Header and footer | on every page | header above the title, footer at the end |
| Page numbers, `papersize` | yes | not applicable |
| Raw blocks | `{=typst}` only | `{=html}` only |
| Fonts | must be installed on the computer | taken from the reader’s computer, with ET Book as a web font fallback |

</div>

# Customisation

## Fonts

The default fonts are Lucida Bright for the text, Gill Sans for titles, captions and notes, and Lucida Console for code, with free alternatives when they are not installed. Change them with:

``` yaml
mainfont: "Libertinus Serif"
sansfont: "Source Sans 3"
codefont: "JetBrains Mono"
fontsize: 11pt
```

For the PDF the fonts must be installed on the computer that renders the document; Typst prints a warning for each missing font and uses the next one in the list. In HTML the fonts are those installed on the reader’s computer; when Lucida Bright is missing the template downloads ET Book, the typeface designed for Tufte’s books.

## HTML layout and colours

The widths of the HTML columns are set with Quarto’s `grid` option:

``` yaml
format:
  tufte-html:
    grid:
      body-width: 620px
      margin-width: 340px
```

Colours and fonts are defined as CSS variables in `_extensions/tufte/tufte.css`. To change them without touching the extension, add a CSS file of your own:

``` yaml
format:
  tufte-html:
    css: my-style.css
```

``` css
:root {
  --tufte-text: #222;
  --tufte-code-bg: #f4f4f4;
}
```

## PDF margins

The PDF margins (1 inch on the left, 3.5 inches on the right) define the text column and the margin. You can change the top and bottom margins with the `margin` option, but changing the left and right ones is not recommended: notes and wide blocks are sized for these values.

# Troubleshooting

**Typst prints “unknown font family”.** A font in the list is not installed. The warning is harmless: Typst uses the next font. Install the font or set `mainfont`, `sansfont` or `codefont` (see the section on fonts).

**The first PDF render fails without internet.** Typst needs to download the `drafting` package once. Connect and render again.

**Notes appear in the text of the PDF instead of the margin.** The `functions` field with `note` and `wideblock` is missing from the YAML header.

**Notes overlap in the PDF.** This can happen when two notes, or a note and a citation, fall on the same line. Move one of them with `dy` (see the section on sidenotes), or move the citation to another sentence.

**Something is missing in one format.** Check whether it is a raw block: `{=typst}` blocks only appear in the PDF and `{=html}` blocks only in HTML.

**`footer-content` written as Typst code.** Older versions of the template required Typst syntax such as `` '`[text]`{=typst}' ``. This still works, but plain text is now enough.

# Credits and license

The template is distributed under the MIT license. It builds on:

- [tufte-memo](https://github.com/nogula/tufte-memo), the Typst template by Noah Gula;
- [christopherkenny/tufte](https://github.com/christopherkenny/tufte), the Quarto extension by Christopher T. Kenny, which includes the [typst-function](https://github.com/christopherkenny/typst-function) filter;
- the [drafting](https://typst.app/universe/package/drafting/) package by Nathan Jessurun (Jessurun 2023);
- for the HTML version, ideas from [Tufte CSS](https://edwardtufte.github.io/tufte-css/) and its ET Book typeface.

Compared with the original extension, this version adds the HTML format, the Italian localisation, support for `papersize`, `number-sections` and Quarto 1.8 callouts, and plain-text `footer-content` and `distribution`.

<div id="refs" class="references csl-bib-body hanging-indent" entry-spacing="0">

<div id="ref-Jessurun2023" class="csl-entry">

Jessurun, Nathan. 2023. “Drafting 0.2.0.” 2023. <https://typst.app/universe/package/drafting/>.

</div>

<div id="ref-Tufte2001" class="csl-entry">

Tufte, Edward R. 2001. *Visual Display of Quantitative Information*. Second. Chesire, Connecticut: Graphics Press.

</div>

</div>

[^1]: The design of Tufte’s books was created by Howard Gralla.

[^2]: This is a sidenote. It is numbered automatically.

[^3]: An unnumbered note, useful for short remarks.

[^4]: This is an ordinary footnote: at the foot of the page in the PDF, at the end of the page in HTML.
