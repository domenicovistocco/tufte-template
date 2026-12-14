# Examples

**English** | [Italiano](#esempi)

Examples made with the template, in English and in Italian: an article and a book, each as a PDF for screen, a PDF for print and a web page.

## Articles

The article is the same as `template.qmd` (English) and `template-it.qmd` (Italian) in the main folder.

| Article | PDF, screen | PDF, print | HTML |
|---|---|---|---|
| [`article-en`](https://github.com/domenicovistocco/tufte-template/tree/main/examples/article-en) — English | [article-screen.pdf](article-en/article-screen.pdf) | [article-print.pdf](article-en/article-print.pdf) | [web page](https://domenicovistocco.github.io/tufte-template/examples/article-en/article.html) |
| [`article-it`](https://github.com/domenicovistocco/tufte-template/tree/main/examples/article-it) — Italian | [articolo-schermo.pdf](article-it/articolo-schermo.pdf) | [articolo-stampa.pdf](article-it/articolo-stampa.pdf) | [web page](https://domenicovistocco.github.io/tufte-template/examples/article-it/articolo.html) |

## Books

The two books have the same content: each chapter explains and shows one feature of the template — sidenotes, margin figures, wide blocks, parts, chapters, appendices and the two layouts.

| Book | PDF, screen | PDF, print | HTML |
|---|---|---|---|
| [`book-en`](https://github.com/domenicovistocco/tufte-template/tree/main/examples/book-en) — English | [book-screen.pdf](book-en/book-screen.pdf) | [book-print.pdf](book-en/book-print.pdf) | [website](https://domenicovistocco.github.io/tufte-template/examples/book-en/html/) |
| [`book-it`](https://github.com/domenicovistocco/tufte-template/tree/main/examples/book-it) — Italian | [libro-schermo.pdf](book-it/libro-schermo.pdf) | [libro-stampa.pdf](book-it/libro-stampa.pdf) | [website](https://domenicovistocco.github.io/tufte-template/examples/book-it/html/) |

In the **screen** layout the wide margin is always on the right. In the **print** layout it is on the outside of each page, and book chapters open on a right-hand page; print it on both sides of the paper. The HTML versions are shown through GitHub Pages; the files themselves are in the `html` folder of each book and next to each article.

## Rendering an example

The template is not included in these folders: add it first, then render. Books need Quarto 1.9 or later.

```bash
cd examples/book-en
quarto add domenicovistocco/tufte-template
quarto render --to tufte-typst -M media:screen
quarto render --to tufte-typst -M media:print
quarto render --to tufte-html
```

The output of a book is saved in the `_book` folder. For an article, render the `.qmd` file in the same way: `quarto render article.qmd`.

---

<a id="esempi"></a>

# Esempi

[English](#examples) | **Italiano**

Esempi fatti con il template, in inglese e in italiano: un articolo e un libro, ciascuno come PDF per lo schermo, PDF per la stampa e pagina web.

## Articoli

L'articolo è lo stesso di `template.qmd` (inglese) e `template-it.qmd` (italiano) nella cartella principale.

| Articolo | PDF, schermo | PDF, stampa | HTML |
|---|---|---|---|
| [`article-en`](https://github.com/domenicovistocco/tufte-template/tree/main/examples/article-en) — inglese | [article-screen.pdf](article-en/article-screen.pdf) | [article-print.pdf](article-en/article-print.pdf) | [pagina web](https://domenicovistocco.github.io/tufte-template/examples/article-en/article.html) |
| [`article-it`](https://github.com/domenicovistocco/tufte-template/tree/main/examples/article-it) — italiano | [articolo-schermo.pdf](article-it/articolo-schermo.pdf) | [articolo-stampa.pdf](article-it/articolo-stampa.pdf) | [pagina web](https://domenicovistocco.github.io/tufte-template/examples/article-it/articolo.html) |

## Libri

I due libri hanno lo stesso contenuto: ogni capitolo spiega e mostra una funzione del template — note a margine, figure nel margine, blocchi larghi, parti, capitoli, appendici e le due impaginazioni.

| Libro | PDF, schermo | PDF, stampa | HTML |
|---|---|---|---|
| [`book-en`](https://github.com/domenicovistocco/tufte-template/tree/main/examples/book-en) — inglese | [book-screen.pdf](book-en/book-screen.pdf) | [book-print.pdf](book-en/book-print.pdf) | [sito](https://domenicovistocco.github.io/tufte-template/examples/book-en/html/) |
| [`book-it`](https://github.com/domenicovistocco/tufte-template/tree/main/examples/book-it) — italiano | [libro-schermo.pdf](book-it/libro-schermo.pdf) | [libro-stampa.pdf](book-it/libro-stampa.pdf) | [sito](https://domenicovistocco.github.io/tufte-template/examples/book-it/html/) |

Nella versione per lo **schermo** il margine ampio è sempre a destra. Nella versione per la **stampa** è sul lato esterno di ogni pagina e i capitoli dei libri iniziano su una pagina dispari; va stampata fronte e retro. Le versioni HTML si vedono tramite GitHub Pages; i file sono nella cartella `html` di ogni libro e accanto a ogni articolo.

## Compilare un esempio

Il template non è incluso in queste cartelle: va aggiunto prima di compilare. I libri richiedono Quarto 1.9 o successivo.

```bash
cd examples/book-it
quarto add domenicovistocco/tufte-template
quarto render --to tufte-typst -M media:screen
quarto render --to tufte-typst -M media:print
quarto render --to tufte-html
```

Il risultato di un libro viene salvato nella cartella `_book`. Per un articolo, compila il file `.qmd` allo stesso modo: `quarto render articolo.qmd`.
