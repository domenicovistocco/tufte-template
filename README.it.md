# tufte — un template in stile Tufte per Quarto (PDF e HTML)

[English](README.md) | **Italiano**

Un template Quarto che riproduce l'impaginazione dei libri di Edward Tufte — una colonna di testo stretta, note e figure in un ampio margine destro, titoli senza grazie — **in PDF (con Typst) e in HTML, dallo stesso file sorgente**.

![Output PDF](images/preview-pdf.png)

![Output HTML](images/preview-html.png)

## Funzioni

- **Note a margine** numerate e non numerate: `[testo]{.note}`
- **Blocchi nel margine** per figure, tabelle e testo: `::: {.note}`
- **Blocchi larghi** su testo e margine: `::: {.wideblock}`
- **Citazioni nel margine**, con la bibliografia completa alla fine
- Diciture fisse in **inglese o italiano** (`lang: it`), carta A4 o US letter
- Intestazione e piè di pagina, filigrana per le bozze, indice, sezioni numerate

## Installazione

Per creare un nuovo documento dal template:

```bash
quarto use template domenicovistocco/tufte-template
```

oppure, per aggiungere i formati a un progetto esistente:

```bash
quarto add domenicovistocco/tufte-template
```

Serve Quarto 1.7.19 o successivo. La prima compilazione in PDF richiede una connessione a internet, per scaricare il pacchetto Typst `drafting`.

## Uso

```yaml
---
title: La mia relazione
lang: it
date-format: "D MMMM YYYY"
papersize: a4
format:
  tufte-typst: default
  tufte-html: default
functions:
  - note
  - wideblock
---

Un testo con una nota a margine.[Questa sta nel margine.]{.note}
```

```bash
quarto render relazione.qmd                  # PDF e HTML
quarto render relazione.qmd --to tufte-html  # solo HTML
```

`template-it.qmd` è un esempio completo in italiano.

## Documentazione

La guida completa descrive tutte le opzioni, la sintassi per note, figure e blocchi larghi, le citazioni, le lingue, la personalizzazione e la soluzione dei problemi:

- [GUIDA.md](GUIDA.md) — leggibile qui su GitHub
- [guida.pdf](guida.pdf) e [guida.html](https://domenicovistocco.github.io/tufte-template/guida.html) — con note e figure nel margine

## Crediti

Basato su [christopherkenny/tufte](https://github.com/christopherkenny/tufte) di Christopher T. Kenny, che adatta [nogula/tufte-memo](https://github.com/nogula/tufte-memo) di Noah Gula. Questa versione aggiunge il formato HTML, la localizzazione in italiano, `papersize`, `number-sections`, i riquadri di Quarto 1.8, i piè di pagina in testo semplice e alcune correzioni. Licenza MIT: vedi [LICENSE](LICENSE).
