# Examples

**English** | [Italiano](#esempi)

Two example books made with the template, one in English and one in Italian. They have the same content: each chapter explains and shows one feature of the template — sidenotes, margin figures, wide blocks, parts, chapters, appendices and the two layouts.

| Book | Screen layout | Print layout |
|---|---|---|
| [`book-en`](book-en) — English | [book-screen.pdf](book-en/book-screen.pdf) | [book-print.pdf](book-en/book-print.pdf) |
| [`book-it`](book-it) — Italian | [libro-schermo.pdf](book-it/libro-schermo.pdf) | [libro-stampa.pdf](book-it/libro-stampa.pdf) |

In the **screen** layout the wide margin is always on the right. In the **print** layout it is on the outside of each page, and chapters open on a right-hand page; print it on both sides of the paper.

For articles, see [`template.qmd`](../template.qmd) and [`template-it.qmd`](../template-it.qmd) in the main folder.

## Rendering an example

The examples need Quarto 1.9 or later. The template is not included in these folders: add it first, then render.

```bash
cd examples/book-en
quarto add domenicovistocco/tufte-template
quarto render --to tufte-typst -M media:screen
quarto render --to tufte-typst -M media:print
quarto render --to tufte-html
```

The output is saved in the `_book` folder.

---

<a id="esempi"></a>

# Esempi

[English](#examples) | **Italiano**

Due libri di esempio fatti con il template, uno in inglese e uno in italiano. Hanno lo stesso contenuto: ogni capitolo spiega e mostra una funzione del template — note a margine, figure nel margine, blocchi larghi, parti, capitoli, appendici e le due impaginazioni.

| Libro | Versione per lo schermo | Versione per la stampa |
|---|---|---|
| [`book-en`](book-en) — inglese | [book-screen.pdf](book-en/book-screen.pdf) | [book-print.pdf](book-en/book-print.pdf) |
| [`book-it`](book-it) — italiano | [libro-schermo.pdf](book-it/libro-schermo.pdf) | [libro-stampa.pdf](book-it/libro-stampa.pdf) |

Nella versione per lo **schermo** il margine ampio è sempre a destra. Nella versione per la **stampa** è sul lato esterno di ogni pagina e i capitoli iniziano su una pagina dispari; va stampata fronte e retro.

Per gli articoli, vedi [`template.qmd`](../template.qmd) e [`template-it.qmd`](../template-it.qmd) nella cartella principale.

## Compilare un esempio

Gli esempi richiedono Quarto 1.9 o successivo. Il template non è incluso in queste cartelle: va aggiunto prima di compilare.

```bash
cd examples/book-it
quarto add domenicovistocco/tufte-template
quarto render --to tufte-typst -M media:screen
quarto render --to tufte-typst -M media:print
quarto render --to tufte-html
```

Il risultato viene salvato nella cartella `_book`.
