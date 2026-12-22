# Changelog

All notable changes to this template. Versions follow the `version` field of `_extensions/tufte/_extension.yml`.

## 2.6.0 — 2026-12-22

### Added

- HTML: `code-wide-blocks`, a list of CSS selectors, gives other blocks the width of wide code when `code-width: wide` is set — for example the question boxes of exams2forms (`[".webex-check"]`), so that their code fits on one line. These blocks follow the rules of wide code: from 992 pixels up, never past the margin column, and below a margin note that would cover them. Without the option nothing changes.

## 2.5.1 — 2026-12-22

### Fixed

- HTML, `code-width: wide`: code inside a framed container — a border on the right or a background of its own, such as the question boxes of exams2forms (`.webex-question`, `.webex-check`) — stays inside it, like code in a callout, instead of crossing its border. A box with only a line on its left, such as a side-lined aside, still lets the code reach into the margin.

## 2.5.0 — 2026-12-22

### Added

- HTML: `code-width: wide`, with the same meaning as in the PDF. On screens of 992 pixels or more, code blocks, the text output of cells and quarto-live exercises (`.exercise-cell`) all take the same width, about 80 characters of code (never less than the text column), reaching into the margin but not past it. Plots, tables and figures stay in the text column, and so does code in callouts, margin notes and figures. A block that would run into a margin note above it starts below the note. On narrower screens and in print nothing changes. New files `tufte-widecode.css` and `tufte-widecode.js`, included only in pages that use the option.
- HTML: `code-size` sets the size of code blocks, as a CSS size.
- Example books: `code-width: wide` in HTML too.

Without the new options, HTML pages are unchanged.

## 2.4.1 — 2026-12-21

### Fixed

- PDF: a wide block, or wide code, that follows a margin note near the bottom of a page, with no room left below the note, now moves to the next page. Before, it still covered the note and Typst warned that the document did not converge. In the print layout the block takes the side of the page where it actually starts.

## 2.4.0 — 2026-12-21

### Added

- PDF: `code-width: wide` lets code blocks and their output span the text column and the margin, at 9pt (about 80 characters per line). In the print layout every line goes towards the outside of its own page, so a block that continues on the next page stays inside the paper. Code in callouts, margin notes, wide blocks and captioned figures or listings keeps its place. New file `tufte-code.lua`.
- PDF: `code-size` sets the size of code blocks (default 10pt, 9pt with wide code).
- HTML: a div with a class of its own that holds a margin note stays in the text column, with its borders and background, and its notes go in the margin (new script `tufte-boxed.js`, included only in pages that need it). Until now Quarto stretched such a div across the whole window. CSS written to work around this (rules on `.mybox.page-columns`) is no longer needed and no longer applies.

### Changed

- PDF: a wide block, or wide code, never covers a margin note from the paragraph before: it starts below the note.
- PDF: DejaVu Sans Mono always follows the font set in `codefont`, so code stays monospaced when that font is missing (Quarto accepts only one name for `codefont`).
- Example books: a section on wide code and one on notes in a box; the PDF uses `code-width: wide`.

Documents without the new options look as before, except for HTML divs that hold notes and wide blocks that covered a note.

## 2.3.0 — 2026-12-20

### Changed

- HTML: code blocks are coloured, with the same colours Typst uses in the PDF (new style file `tufte.theme`). Until now the HTML code was printed in black with Quarto 1.9 and later. A style set in the document, with `syntax-highlighting` or `highlight-style`, still takes precedence; `syntax-highlighting: none` restores black code.

## 2.2.0 — 2026-12-19

### Added

- HTML books: the sidebar lists the sections of the open chapter under its entry, and marks the section being read with `aria-current` while the page scrolls; the open chapter is scrolled into view in the sidebar. The depth follows `toc-depth`; with `toc: false`, or on pages without sections, only the chapters are listed. On narrow screens the sections are in the menu, which closes after a section is chosen. The script is in `tufte-sidebar.js`; the page's own table of contents stays hidden. Articles and PDFs are unchanged.

### Changed

- Example books: a section title with an accented letter ("Screen and print: why two versions", "Schermo e stampa: perché due versioni"); PDF and HTML versions rendered again.

## 2.1.2 — 2026-12-19

### Changed

- Fonts set in a document (`mainfont`, `sansfont`, `codefont`) now replace the template's fonts instead of being added to them. Before, Quarto merged the document's fonts with the lists in `_extension.yml`: Typst warned about every font of the merged list that was not installed, and choosing a font already in the list (for example Gill Sans) had no effect.
- The default font lists are now only in the Typst files (`typst-template.typ`, `definitions.typ`, `biblio.typ`) and are used when the document sets no fonts; `mainfont`, `sansfont` and `codefont` were removed from `_extension.yml`, together with the filter `tufte-fonts.lua`, no longer needed.
- Text font list: "Linux Libertine" replaced by "Libertinus Serif", which is bundled with Typst; "New CM", which matched no font, removed. Same change in the HTML fallback list.
- README and guides explain how to choose fonts and that "unknown font family" warnings are harmless.

### Upgrading from 2.1.0

- Documents need no changes, but the PDF may look slightly different. Code is now always set in a monospaced font, even without Lucida Console, so some lines may break at a different point; on macOS, titles and captions use Gill Sans.

### Fixed

- Ordinary footnotes (`^[...]`) used Typst's default font instead of the main font.
- In the print layout (`media: print`) some documents with citations in the margin did not converge ("document did not converge within five attempts"): margin notes on left-hand pages are now placed with a constant offset instead of one computed page by page. Their position is unchanged.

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
