# Changelog

All notable changes to this template. Versions follow the `version` field of `_extensions/tufte/_extension.yml`.

## 2.1.1 — 2026-12-19

### Fixed

- Fonts written directly in the Typst files now follow the lists in `_extension.yml`: code blocks used Lucida Console, sidenote numbers Lucida Bright, and the sans-serif fallback was Gill Sans MT alone.
- Fonts set in a document (`mainfont`, `sansfont`, `codefont`) now take precedence over the template's lists. Quarto appends a document's fonts after the extension's, so they were used only when none of the template's fonts was installed; the new filter `tufte-fonts.lua` puts them first and keeps the template's lists as fallbacks.
- The date under the authors (articles) and the title of the contents page (books) used Typst's default font; they now use the sans-serif and the main font.

### Changed

- `sansfont` adds Gill Sans after Gill Sans MT, so macOS uses its own Gill Sans; `codefont` adds Menlo and DejaVu Sans Mono after Lucida Console.

### Other

- Claude, the AI assistant by Anthropic, added to the contributors in the README and in the guides.
- Added this changelog, and the `.gitignore` and `.quartoignore` files to the repository.

## 2.1.0 — 2026-12-14

### Added

- Books: Quarto book projects (Quarto 1.9 or later) and single files with `book: true`. Title page, contents, roman-numbered front matter, parts, chapters, appendices, numbering by chapter, running headers with the chapter title; HTML books with chapter titles styled as in the PDF.
- `media: print` for two-sided printing: wide margin, sidenotes, wide blocks, header and page numbers on the outside of each page; chapters open on a right-hand page. `media: screen` (default) keeps the margin on the right.
- `examples` folder: an article and a book, in English and Italian, as PDF for screen, PDF for print and HTML.

### Changed

- Sidenotes in books are numbered from 1 in each chapter.

### Fixed

- Spurious paragraph-spacing warning with recent Typst versions.
- The appendices divider page was labelled as a part.
- "References" heading shown in HTML pages with cross-references but no citations.

## 2.0.0 — 2026-12-13

### Added

- HTML format (`tufte-html`) with the same layout as the PDF: sidenotes, margin figures, wide blocks, margin citations, running header and footer.
- Italian localisation of the fixed strings with `lang: it`; Italian example `template-it.qmd`.
- `papersize` and `number-sections` support; plain-text and Markdown `footer-content` and `distribution`, with a different footer on the first page.
- Complete user guide in English and Italian, as PDF, HTML and Markdown.

### Fixed

- The first sidenote was numbered 0 in the PDF.
- Callouts failed with Quarto 1.8.
- Long tables did not break across pages.

## 1.1.0 and earlier

See [christopherkenny/tufte](https://github.com/christopherkenny/tufte), the extension this template is based on.
