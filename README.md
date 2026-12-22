# tufte — a Tufte-style template for Quarto (PDF and HTML)

**English** | [Italiano](README.it.md)

A Quarto template that reproduces the layout of Edward Tufte's books — a narrow text column, sidenotes and figures in a wide right margin, sans-serif titles — **in PDF (via Typst) and in HTML, from the same source file**.

![PDF output](images/preview-pdf.png)

![HTML output](images/preview-html.png)

## Features

- Numbered and unnumbered **sidenotes**: `[text]{.note}`
- **Margin blocks** for figures, tables and text: `::: {.note}`
- **Wide blocks** spanning text and margin: `::: {.wideblock}`
- **Citations in the margin**, with the full bibliography at the end
- Fixed strings in **English or Italian** (`lang: it`), A4 or US letter paper
- Running header and footer, draft watermark, table of contents, numbered sections
- **Books** (Quarto ≥ 1.9): title page, contents, parts, chapters, appendices, numbering by chapter
- **Screen or print layout** (`media: print`): in print, margins alternate between left and right pages
- **Wide code** in PDF and HTML (`code-width: wide`): code and output reach into the margin, about 80 characters wide

## Installation

Create a new document from the template:

```bash
quarto use template domenicovistocco/tufte-template
```

or add the formats to an existing project:

```bash
quarto add domenicovistocco/tufte-template
```

Requires Quarto 1.7.19 or later (1.9 or later for books). The first PDF render needs an internet connection, to download the Typst package `drafting`.

## Usage

```yaml
---
title: My report
format:
  tufte-typst: default
  tufte-html: default
functions:
  - note
  - wideblock
---

Some text with a sidenote.[This sits in the margin.]{.note}
```

```bash
quarto render report.qmd                  # PDF and HTML
quarto render report.qmd --to tufte-html  # HTML only
```

`template.qmd` (English) and `template-it.qmd` (Italian) are complete examples. For books, see the chapter *Books* of the guide.

## Fonts

The PDF uses Lucida Bright for the text, Gill Sans for titles and notes and Lucida Console for code, with alternatives when they are missing (see the guide for the full lists). To choose your own, set them in the document header; each replaces the template's default:

```yaml
mainfont: "Libertinus Serif"
sansfont: "Source Sans 3"
codefont: "JetBrains Mono"
```

A font set in the document replaces the template's whole list, so if it is not installed Typst uses Libertinus Serif (for code, DejaVu Sans Mono). To keep fallbacks of your own, give a list, for example `sansfont: ["Gill Sans", "TeX Gyre Heros"]`.

`quarto typst fonts` lists the installed fonts that Typst can use. Warnings such as `unknown font family: lucida bright` are harmless: Typst simply uses the next font of the list.

## Examples

The [`examples`](examples) folder contains an example article and an example book, in English and in Italian, each as a PDF for screen, a PDF for print and a web page, with their sources.

## Changes

See [CHANGELOG.md](CHANGELOG.md).

## Documentation

The complete user guide covers every option, the markup for notes, figures and wide blocks, citations, languages, customisation and troubleshooting:

- [GUIDE.md](GUIDE.md) — readable here on GitHub
- [guide.pdf](guide.pdf) and [guide.html](https://domenicovistocco.github.io/tufte-template/guide.html) — with notes and figures in the margin

## Credits

**Contributors:** Domenico Vistocco (maintainer); Claude, the AI assistant by Anthropic, which helped develop the HTML format, books, the print layout, the Italian localisation, the guides and the examples.

Based on [christopherkenny/tufte](https://github.com/christopherkenny/tufte) by Christopher T. Kenny, which adapts [nogula/tufte-memo](https://github.com/nogula/tufte-memo) by Noah Gula. This version adds the HTML format, books, the print layout, Italian localisation, `papersize`, `number-sections`, Quarto 1.8 callouts, plain-text footers and a few fixes. MIT license: see [LICENSE](LICENSE).
