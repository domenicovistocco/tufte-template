# Il template tufte per Quarto
Domenico Vistocco
22 dicembre 2026

> Questa è la versione Markdown della guida, quella che mostra GitHub. La stessa guida è disponibile anche in [PDF](guida.pdf) e come [pagina web](https://domenicovistocco.github.io/tufte-template/guida.html), dove note e figure compaiono nel margine.

# Panoramica

Questo template porta in Quarto l’impaginazione dei libri di Edward Tufte[^1]: una colonna di testo comoda da leggere, un ampio margine destro dove note, riferimenti e piccole figure stanno accanto al testo a cui si riferiscono, e una tipografia sobria, con titoli e didascalie senza grazie.

Lo stesso file `.qmd` può essere compilato in due formati:

- `tufte-typst`, un PDF composto con Typst;
- `tufte-html`, una pagina web con la stessa impaginazione.

Il template si basa sull’estensione Quarto di Christopher T. Kenny, che a sua volta adatta il template Typst `tufte-memo` di Noah Gula. Questa versione aggiunge il formato HTML, la localizzazione in italiano, il formato A4 e alcune correzioni (vedi <a href="#sec-crediti" class="quarto-xref">Sezione 12</a>).

Le funzioni principali sono:

- **note a margine**, numerate o no, scritte con un semplice span;
- **blocchi nel margine**, per figure, tabelle o testo che stanno nel margine;
- **blocchi larghi**, che occupano insieme la colonna del testo e il margine;
- **citazioni nel margine**, con la bibliografia completa alla fine;
- **diciture fisse in inglese o in italiano**, scelte con `lang`;
- **intestazione e piè di pagina**, con filigrana opzionale per le bozze;
- **libri**, con frontespizio, indice, parti, capitoli e appendici (<a href="#sec-libri" class="quarto-xref">Sezione 6</a>);
- **un’impaginazione per lo schermo e una per la stampa**: in stampa i margini si alternano tra pagine pari e dispari (<a href="#sec-media" class="quarto-xref">Sezione 7</a>).

Per il design originale si può vedere uno qualsiasi dei libri di Tufte, per esempio Tufte (2001).

# Installazione

## Requisiti

Serve [Quarto](https://quarto.org) 1.7.19 o successivo per gli articoli, e Quarto 1.9 o successivo per i libri. Il template è stato provato con Quarto 1.8 e 1.12. Typst è incluso in Quarto, quindi non c’è altro da installare.

La prima volta che si compila un PDF, Typst scarica il pacchetto `drafting` Jessurun (2023) da Typst Universe: serve quindi una connessione a internet. Il pacchetto viene poi conservato sul computer.

## Creare un nuovo documento

Per creare una nuova cartella con il template e due documenti di esempio, esegui in un terminale:

``` bash
quarto use template domenicovistocco/tufte-template
```

Quarto chiede il nome della cartella e vi copia:

- l’estensione, in `_extensions/`;
- `template.qmd`, l’esempio in inglese, rinominato come la cartella;
- `template-it.qmd`, l’esempio in italiano;
- `bibliography.bib`, una bibliografia di esempio.

## Aggiungere il formato a un progetto esistente

Se hai già un progetto e ti servono solo i formati, esegui nella cartella del progetto:

``` bash
quarto add domenicovistocco/tufte-template
```

Poi usa `tufte-typst` e/o `tufte-html` nel campo `format` dei tuoi documenti (vedi <a href="#sec-iniziare" class="quarto-xref">Sezione 3</a>).

## Aggiornare

Per ottenere l’ultima versione dell’estensione:

``` bash
quarto update domenicovistocco/tufte-template
```

L’estensione si trova nella cartella `_extensions` del progetto: conviene salvarla insieme al documento, così il documento si compila sempre con la versione che hai usato.

# Per iniziare

Un documento minimo è fatto così:

``` markdown
---
title: La mia relazione
author: Mario Rossi
date: today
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

# Introduzione

Un testo con una nota a margine.[Questa sta nel margine.]{.note}
```

Il campo `functions` è necessario per il PDF: indica al filtro `typst-function` che `.note` e `.wideblock` vanno trasformati nelle funzioni Typst con lo stesso nome. Il formato HTML non ne ha bisogno, ma non dà fastidio.

Per compilare entrambi i formati:

``` bash
quarto render relazione.qmd
```

Per compilarne uno solo, o per vedere l’anteprima HTML mentre scrivi:

``` bash
quarto render relazione.qmd --to tufte-typst
quarto render relazione.qmd --to tufte-html
quarto preview relazione.qmd --to tufte-html
```

In RStudio o Positron il pulsante **Render** compila il primo formato elencato in `format`.

# Opzioni del documento

Tutte le opzioni vanno nell’intestazione YAML del documento. Quelle della <a href="#tbl-opzioni" class="quarto-xref">Tabella 1</a> sono specifiche del template o hanno un comportamento particolare; tutte le altre opzioni di Quarto per Typst o HTML si usano come al solito.

<div id="tbl-opzioni">

Tabella 1: Opzioni del template.

| Opzione | Cosa fa | Esempio |
|----|----|----|
| `title`, `subtitle` | Titolo e sottotitolo, in maiuscolo. | `title: Relazione annuale` |
| `shorttitle` | Titolo breve per l’intestazione delle pagine (altrimenti si usa il titolo). | `shorttitle: Relazione 2026` |
| `author` | Autori, secondo lo [schema di Quarto](https://quarto.org/docs/journals/authors.html). Mostra nome, prima affiliazione ed email, fino a tre per riga. | vedi sotto |
| `date` | Data sotto gli autori. Funzionano `today` e `last-modified`. | `date: today` |
| `date-format` | Formato della data. Il predefinito è `MMMM DD, YYYY`, all’americana. | `date-format: "D MMMM YYYY"` |
| `abstract` | Sommario, in carattere senza grazie su tutta la larghezza. |  |
| `document-number` | Numero di riferimento, nell’intestazione e sotto la data. | `document-number: RT-2026-04` |
| `publisher` | Seconda riga dell’intestazione delle pagine. | `publisher: Dipartimento X` |
| `footer-content` | Testo del piè di pagina. Con due valori, il primo vale per la prima pagina e il secondo per le altre. | vedi <a href="#sec-piede" class="quarto-xref">Sezione 4.2</a> |
| `distribution` | Aggiunge “Distribuzione riservata a …” al piè di pagina. | `distribution: partner del progetto` |
| `draft` | Aggiunge “Documento in bozza” al piè di pagina e la filigrana BOZZA. | `draft: true` |
| `lang` | Lingua delle diciture fisse: `en` (predefinita) o `it`. | `lang: it` |
| `papersize` | Formato della carta del PDF: `us-letter` (predefinito) o `a4`. | `papersize: a4` |
| `media` | Impaginazione del PDF: `screen` (predefinita), margine sempre a destra; `print`, margine sul lato esterno di ogni pagina. | vedi <a href="#sec-media" class="quarto-xref">Sezione 7</a> |
| `book` | Impaginazione da libro per un singolo file (i progetti libro la usano da soli). | vedi <a href="#sec-libri" class="quarto-xref">Sezione 6</a> |
| `code-width` | Con `wide` i blocchi di codice e il loro output entrano nel margine, per circa 80 caratteri; con `text` (predefinito) restano nella colonna del testo. Va indicata per ciascun formato. | vedi <a href="#sec-codice" class="quarto-xref">Sezione 5.8.1</a> |
| `code-wide-blocks` | Solo HTML, con `code-width: wide`: selettori CSS di altri blocchi che prendono la larghezza del codice largo. | `[".webex-check"]` |
| `code-size` | Corpo dei blocchi di codice. Nel PDF il predefinito è 10pt, o 9pt con `code-width: wide`; in HTML una misura CSS qualsiasi. | `code-size: 8.5pt` |
| `toc`, `toc-title` | Indice dopo il sommario, con il suo titolo. | `toc: true` |
| `number-sections` | Titoli di sezione numerati. | `number-sections: true` |
| `mainfont`, `sansfont`, `codefont` | Caratteri per il testo, per titoli e note, e per il codice. | `mainfont: Georgia` |
| `fontsize` | Corpo del testo. Il predefinito è 11pt. | `fontsize: 12pt` |
| `bibliography`, `csl` | File della bibliografia e stile delle citazioni. | `bibliography: refs.bib` |
| `reference-section-title` | Titolo della bibliografia (predefinito “Bibliografia” con `lang: it`). | `reference-section-title: Fonti` |

</div>

## Autori

Gli autori seguono lo schema standard di Quarto. Per ogni autore il template mostra il nome, la prima affiliazione e l’indirizzo email:

``` yaml
author:
  - name: Mario Rossi
    affiliations:
      - name: Università di Qualcosa
    email: mario.rossi@example.org
  - name: Anna Bianchi
    email: "github.com/abianchi"
```

Il campo `email` viene stampato così com’è, quindi si può usare per qualsiasi breve recapito, per esempio un indirizzo GitHub.

## Intestazione, piè di pagina e bozze

Dalla seconda pagina il PDF ha un’intestazione con il `document-number` a sinistra e lo `shorttitle` (o il titolo) a destra, in maiuscolo; `publisher` aggiunge una seconda riga. Il piè di pagina contiene, nell’ordine, `footer-content`, l’avviso di bozza, l’avviso di distribuzione e, dalla seconda pagina, il numero di pagina.

`footer-content` e `distribution` accettano testo semplice e Markdown:

``` yaml
footer-content: "Rapporto interno — *non citare*"
distribution: "membri del comitato scientifico"
```

Per un piè di pagina diverso sulla prima pagina, indica due valori:

``` yaml
footer-content:
  - "Prima pagina: **bozza riservata**"
  - "Pagine successive"
```

In HTML l’intestazione compare sopra il titolo e il piè di pagina alla fine della pagina, seguito dalla filigrana se `draft: true`.

# Scrivere in stile Tufte

## Note a margine

Le note a margine sono l’elemento più caratteristico dei libri di Tufte: brevi commenti che stanno nel margine, accanto alla riga a cui si riferiscono, invece che a piè di pagina.[^2] Si scrivono come uno span con la classe `note`:

``` markdown
Un testo.[Questa è una nota a margine.]{.note}
```

Le note sono numerate automaticamente. Per una nota senza numero[^3] aggiungi `numbered: false` nell’attributo `arguments`:

``` markdown
[Una nota non numerata.]{.note arguments="numbered: false"}
```

Nel PDF le note vicine tra loro vengono spinte verso il basso per non sovrapporsi. Quando il risultato non convince, sposta una nota in alto o in basso con `dy`, che accetta qualsiasi [lunghezza Typst](https://typst.app/docs/reference/layout/length/):

``` markdown
[Una nota spostata in basso.]{.note arguments="dy: 1cm"}
[Una nota spostata in alto, senza numero.]{.note arguments="dy: -2em, numbered: false"}
```

In HTML ogni nota è allineata al paragrafo che la contiene e `dy` viene ignorato. Sugli schermi stretti, come quelli dei telefoni, il margine scompare e le note compaiono sotto il loro paragrafo.

## Note a margine o note a piè di pagina?

Le normali note a piè di pagina del Markdown, `^[così]`, continuano a funzionare.[^4] Vanno a piè di pagina nel PDF e in fondo al documento in HTML, e hanno una numerazione separata da quella delle note a margine. Usa le note a margine per le osservazioni che il lettore deve vedere mentre legge, e quelle a piè di pagina per il materiale che può aspettare, come i dettagli tecnici lunghi.

## Blocchi nel margine

Un div con la classe `note` mette nel margine qualsiasi contenuto: un paragrafo, un elenco, una tabella, una figura.

``` markdown
::: {.note arguments="numbered: false"}
Un'osservazione più lunga, magari con un elenco:

- primo punto;
- secondo punto.
:::
```

L’uso più comune dei blocchi nel margine è per le piccole figure (vedi <a href="#sec-figure" class="quarto-xref">Sezione 5.5</a>).

Le note a margine funzionano anche dentro un div con una classe tua, per esempio un riquadro con lo stile nel tuo CSS (`::: {.riquadro}`). In HTML il div resta nella colonna del testo, con i suoi bordi e il suo sfondo, e le sue note vanno nel margine accanto al loro paragrafo; sugli schermi stretti compaiono sotto il paragrafo. A portarle nel margine è un piccolo script; senza JavaScript le note restano sotto il loro paragrafo. I callout non cambiano.

## Blocchi larghi

Un div con la classe `wideblock` occupa insieme la colonna del testo e il margine. Si usa per contenuti che hanno bisogno di spazio — una tabella grande, una figura ampia, un’equazione lunga — o per un passaggio in una pagina senza note:

``` markdown
::: {.wideblock}
Contenuto largo quanto il testo e il margine insieme.
:::
```

La <a href="#tbl-opzioni" class="quarto-xref">Tabella 1</a> qui sopra è un esempio di tabella in un blocco largo.

Nel PDF un blocco largo non copre mai una nota a margine: se una nota del paragrafo appena prima scende oltre l’inizio del blocco, il blocco comincia sotto la nota, o nella pagina seguente se non resta spazio. Nella colonna del testo resta così uno spazio vuoto; per evitarlo, metti la nota prima nel paragrafo o aggiungi una frase tra il paragrafo e il blocco.

## Figure

Le figure si possono collocare in tre modi. Una figura normale sta nella colonna del testo; questa è la <a href="#fig-punti" class="quarto-xref">Figura 1</a>, scritta con la normale sintassi di Quarto:

``` markdown
![Un grafico a punti nella colonna del testo.](images/dot-plot.svg){#fig-punti width=60%}
```

<div id="fig-punti">

<img src="images/dot-plot.svg" style="width:60.0%" />

Figura 1: Un grafico a punti nella colonna del testo.

</div>

Una figura dentro un `wideblock` occupa il testo e il margine, come la <a href="#fig-larga" class="quarto-xref">Figura 2</a>:

``` markdown
::: {.wideblock}
![Piccoli multipli su tutta la larghezza.](images/small-multiples.svg){#fig-larga}
:::
```

<div id="fig-larga">

![](images/small-multiples.svg)

Figura 2: Piccoli multipli su tutta la larghezza: quattro serie, con il massimo e il minimo evidenziati.

</div>

Una figura dentro un blocco nel margine sta nel margine, come la <a href="#fig-margine" class="quarto-xref">Figura 3</a>. Nel PDF la sua posizione verticale si regola con `dy`:

> <div id="fig-margine">
>
> ![](images/dot-plot.svg)
>
> Figura 3: Una figura nel margine.
>
> </div>

``` markdown
::: {.note arguments="numbered: false"}
![Una figura nel margine.](images/dot-plot.svg){#fig-margine}
:::
```

Le figure prodotte dai blocchi di codice funzionano allo stesso modo: basta mettere il blocco dentro il div.

```` markdown
::: {.wideblock}
```{r}
#| label: fig-andamento
#| fig-cap: "Un grafico largo fatto con R."
plot(cars)
```
:::
````

## Citazioni e bibliografia

Le citazioni usano la [normale sintassi di Quarto](https://quarto.org/docs/authoring/citations.html): `@Tufte2001` oppure `[@Tufte2001, p. 7]`. Quando il documento ha una `bibliography`, ogni citazione compare anche nel margine, accanto al testo, e l’elenco completo dei riferimenti è stampato alla fine con il titolo “Bibliografia” (o “References” in inglese).

I due formati mostrano le citazioni in modo leggermente diverso:

- nel PDF il testo mostra un numero, come \[1\], e il margine un riferimento breve con autore, anno e titolo;
- in HTML il testo mostra autore e anno, e il margine il riferimento completo.

Lo stile della bibliografia finale si cambia con `csl`, indicando uno qualsiasi degli stili del [repository di Zotero](https://www.zotero.org/styles).

## Riferimenti incrociati

I riferimenti incrociati di Quarto funzionano come al solito. Le figure sono numerate 1, 2, 3; le tabelle con numeri romani (I, II, III), come nei libri di Tufte; equazioni e sezioni sono numerate quando hanno un’etichetta:

``` markdown
Vedi la @fig-larga, la @tbl-opzioni, l'@eq-pitagora e la @sec-figure.
```

<span id="eq-pitagora">$$
a^2 + b^2 = c^2
 \qquad(1)$$</span>

I riferimenti alle sezioni, come <a href="#sec-figure" class="quarto-xref">Sezione 5.5</a>, richiedono `number-sections: true`.

## Tabelle, codice, riquadri ed equazioni

Tabelle, blocchi di codice, riquadri (callout) ed equazioni non richiedono una sintassi particolare. Le didascalie delle tabelle stanno sopra la tabella e quelle delle figure sotto, in carattere senza grazie. I blocchi di codice hanno uno sfondo grigio chiaro, e il codice è colorato con pochi colori tenui, gli stessi nel PDF e in HTML: funzioni in blu, parole chiave e operatori in rosso, numeri in magenta, testi tra virgolette in verde, commenti in grigio. Per usare un altro stile in HTML basta indicarlo nel documento, per esempio `syntax-highlighting: github` (`highlight-style: github` prima di Quarto 1.9); con `syntax-highlighting: none` il codice è stampato in nero.

### Codice largo

Nel PDF la colonna del testo è stretta: le righe lunghe di codice, e soprattutto l’output di R o di Python (stampe di tabelle, avvisi), vanno a capo e diventano difficili da leggere. Con `code-width: wide` ogni blocco di codice e ogni output occupa la colonna del testo e il margine, in corpo 9, e in una riga entrano circa 80 caratteri:

``` yaml
format:
  tufte-typst:
    code-width: wide
    code-size: 9pt
  tufte-html:
    code-width: wide
```

Nell’impaginazione per la stampa il codice si estende verso l’esterno di ogni pagina, anche quando un blocco continua nella pagina seguente. Il codice dentro riquadri (callout), note a margine, blocchi larghi e figure o listati con didascalia resta dov’è. `code-size` si può usare anche da solo, per cambiare il corpo del codice nella colonna del testo.

In HTML, `code-width: wide` dà la stessa larghezza ai blocchi di codice, all’output testuale delle celle e agli esercizi di quarto-live: circa 80 caratteri di codice, mai meno della colonna del testo, entrando nel margine ma senza superarlo. Grafici, tabelle e figure della stessa cella restano nella colonna del testo, e così il codice dentro callout, note a margine e figure, e dentro qualunque riquadro chiuso, con un bordo a destra o uno sfondo proprio, come le domande di exams2forms; un riquadro con il solo filo a sinistra lascia uscire il codice. Un blocco che finirebbe sotto una nota a margine soprastante comincia sotto la nota, come nel PDF. Sugli schermi più stretti di 992 pixel, e in stampa, tutto resta nella colonna unica. Altri blocchi possono prendere la stessa larghezza con `code-wide-blocks`, un elenco di selettori CSS: per esempio i riquadri delle domande di exams2forms, così che il loro codice stia su una riga come nel resto del libro:

``` yaml
format:
  tufte-html:
    code-width: wide
    code-wide-blocks: [".webex-check"]
```

Questi blocchi seguono le stesse regole del codice largo: da 992 pixel in su, mai oltre la colonna del margine, e sotto una nota a margine che li coprirebbe. Il codice dentro un blocco con bordo riempie il blocco. In HTML `code-size` accetta una misura CSS, per esempio `0.75rem`. Con R, `options(width = 76)` fa stare l’output stampato nella stessa larghezza.

> [!TIP]
>
> ### Un riquadro
>
> I riquadri funzionano in entrambi i formati. Meglio usarne pochi: lo stile di Tufte si affida alle note a margine più che ai riquadri.

## Codice Typst e HTML grezzo

Si può inserire codice grezzo valido per un solo formato. Il codice Typst grezzo è ignorato in HTML e l’HTML grezzo è ignorato nel PDF; quando servono entrambi, scrivi un blocco per ciascuno:

```` markdown
```{=typst}
#rect(width: 100%, height: 3cm)
```

```{=html}
<div style="width: 100%; height: 3cm; border: 1px solid;"></div>
```
````

# Libri

Il template impagina anche libri, in PDF e in HTML, con le stesse note a margine, figure nel margine e blocchi larghi. I libri richiedono Quarto 1.9 o successivo.

## Creare un libro

Un libro Quarto è un progetto: una cartella con un file `_quarto.yml` e un file `.qmd` per ogni capitolo. Per crearne uno e aggiungere il template:

``` bash
quarto create project book il-mio-libro
cd il-mio-libro
quarto add domenicovistocco/tufte-template
```

Poi modifica `_quarto.yml`:

``` yaml
project:
  type: book

book:
  title: "Il mio libro"
  subtitle: "Un sottotitolo"
  author: "Mario Rossi"
  date: today
  chapters:
    - index.qmd
    - part: "Prima parte"
      chapters:
        - introduzione.qmd
        - metodi.qmd
    - risultati.qmd
  appendices:
    - dati.qmd

bibliography: references.bib
lang: it
date-format: "D MMMM YYYY"
papersize: a4
functions:
  - note
  - wideblock

format:
  tufte-typst:
    media: screen
  tufte-html: default
```

Ogni capitolo inizia con un titolo di primo livello (`# Introduzione`); il primo file, `index.qmd`, è di solito una prefazione e il suo titolo va segnato come non numerato (`# Prefazione {.unnumbered}`). Compila l’intero libro dalla cartella del progetto:

``` bash
quarto render                  # PDF e HTML
quarto render --to tufte-typst # solo PDF
```

Il PDF viene salvato in `_book/`, insieme alla versione HTML.

## Cosa contiene il PDF

- un **frontespizio** con titolo, sottotitolo, autori, editore e data;
- l’**indice**, su una pagina a sé;
- le **pagine iniziali** — frontespizio, indice e capitoli non numerati prima della prima parte o del primo capitolo numerato — numerate in romano (i, ii, iii); il corpo del libro riparte da pagina 1;
- le **parti**, ognuna su una pagina propria (“Parte I”);
- i **capitoli**, che iniziano su una pagina nuova, con “Capitolo 1” sopra il titolo in corsivo;
- le **appendici**, dopo una pagina intitolata “Appendici”, numerate A, B, C;
- figure, tabelle ed equazioni **numerate per capitolo**: Figura 1.1, Tabella 2.3, (A.1);
- un’**intestazione** con il titolo del capitolo e il numero di pagina in basso;
- la **bibliografia**, come ultimo capitolo.

Note a margine, blocchi nel margine, blocchi larghi e citazioni funzionano esattamente come negli articoli; nei libri le note a margine sono numerate da 1 in ogni capitolo.

Esempi completi, in inglese e in italiano, sono nella cartella [`examples`](https://github.com/domenicovistocco/tufte-template/tree/main/examples) del repository, con i PDF per lo schermo e per la stampa.

## Il libro in HTML

La versione HTML è un piccolo sito: una pagina per capitolo, con l’elenco dei capitoli in una barra laterale, una casella di ricerca e i link al capitolo precedente e successivo. I titoli dei capitoli hanno lo stesso stile del PDF, e note e citazioni restano nel margine. Data e autori compaiono solo nella prima pagina. Sotto il capitolo aperto la barra laterale elenca anche i suoi paragrafi, ed evidenzia quello che si sta leggendo mentre si scorre; sugli schermi stretti l’elenco è nel menu. Quanti livelli compaiono dipende da `toc-depth` (3 se non indicato); con `toc: false` la barra mostra solo i capitoli. Il PDF non cambia: i suoi segnalibri hanno già tutti i livelli.

## Un libro in un solo file

Per un libro breve si può usare anche un singolo file `.qmd`: aggiungi `book: true` all’intestazione, e ogni titolo di primo livello diventa un capitolo. Il PDF ha il frontespizio, l’indice e le pagine dei capitoli descritte sopra; l’HTML resta una pagina unica, con l’impaginazione degli articoli.

``` yaml
---
title: Un libro breve
author: Mario Rossi
book: true
number-sections: true
lang: it
format:
  tufte-typst: default
  tufte-html: default
functions:
  - note
  - wideblock
---
```

# Schermo e stampa

L’opzione `media` sceglie tra due impaginazioni del PDF:

- `screen` (predefinita) tiene il margine ampio a destra in tutte le pagine. È la scelta migliore per un PDF da leggere a schermo, dove le pagine si vedono una alla volta.
- `print` mette il margine ampio sul lato esterno di ogni pagina: a destra nelle pagine dispari e a sinistra in quelle pari, come in un libro stampato. Note a margine, figure nel margine, blocchi larghi, intestazione e numeri di pagina seguono il margine. Nei libri, capitoli e parti iniziano su una pagina dispari, e le pagine pari lasciate bianche restano senza intestazione e numero.

``` yaml
format:
  tufte-typst:
    media: print
```

L’opzione vale anche per gli articoli. Per avere entrambe le versioni di un libro, compila due volte:

``` bash
quarto render --to tufte-typst -M media:screen
quarto render --to tufte-typst -M media:print
```

L’HTML non è influenzato da `media`.

# Lingua e formato della carta

Le diciture fisse del template seguono `lang`. L’inglese è la lingua predefinita; l’italiano si attiva con `lang: it`:

<div id="tbl-diciture">

Tabella 2: Diciture fisse in inglese e in italiano.

| Inglese                 | Italiano (`lang: it`)     |
|-------------------------|---------------------------|
| Figure 1                | Figura 1                  |
| Table I                 | Tabella I                 |
| Code 1                  | Codice 1                  |
| Page 2                  | Pagina 2                  |
| Draft document          | Documento in bozza        |
| Distribution limited to | Distribuzione riservata a |
| DRAFT (filigrana)       | BOZZA                     |
| References              | Bibliografia              |
| Contents                | Indice                    |
| Chapter 1               | Capitolo 1                |
| Part I                  | Parte I                   |
| Appendix A              | Appendice A               |

</div>

`lang` imposta anche la sillabazione, le virgolette e i nomi dei mesi. Per le date nell’ordine italiano imposta anche `date-format`, e per la carta europea `papersize`:

``` yaml
lang: it
date-format: "D MMMM YYYY"
papersize: a4
```

Il file `template-it.qmd` è un esempio completo in italiano.

Per aggiungere un’altra lingua, aggiungi una voce con le stesse chiavi a `tufte-strings` in `_extensions/tufte/typst-template.typ` (per il PDF) e a `strings` in `_extensions/tufte/tufte-html.lua` (per l’HTML). Le altre lingue, per ora, ricadono sull’inglese.

# PDF e HTML: cosa cambia

I due formati puntano allo stesso risultato, ma una pagina stampata e una pagina web sono mezzi diversi. La <a href="#tbl-differenze" class="quarto-xref">Tabella 3</a> riassume cosa cambia.

<div id="tbl-differenze">

Tabella 3: Differenze tra i due formati.

| Elemento | PDF (Typst) | HTML |
|----|----|----|
| Note a margine `[…]{.note}` | nel margine, numerate, posizione regolabile con `dy` | nel margine, numerate, allineate al paragrafo; sotto il paragrafo sugli schermi piccoli |
| Note a piè di pagina `^[…]` | a piè di pagina | in fondo al documento |
| Citazioni | numero nel testo, riferimento breve nel margine | autore e anno nel testo, riferimento completo nel margine |
| Intestazione e piè di pagina | su ogni pagina | intestazione sopra il titolo, piè di pagina alla fine |
| Numeri di pagina, `papersize`, `media` | sì | non applicabile |
| Libri | un PDF, con frontespizio e indice | una pagina per capitolo, con barra laterale |
| Blocchi di codice | nella colonna del testo; su testo e margine con `code-width: wide` | nella colonna del testo; circa 80 caratteri, nel margine, con `code-width: wide` |
| Blocchi grezzi | solo `{=typst}` | solo `{=html}` |
| Caratteri | devono essere installati sul computer | quelli del computer di chi legge, con ET Book come carattere web di riserva |

</div>

# Personalizzazione

## Caratteri

Il template usa tre caratteri: uno per il testo (`mainfont`), uno senza grazie per titoli, didascalie e note (`sansfont`) e uno per il codice (`codefont`). Per ciascuno il predefinito è un elenco, e il PDF usa il primo carattere dell’elenco che è installato:

<div id="tbl-caratteri">

Tabella 4: Caratteri predefiniti.

| Opzione    | Caratteri predefiniti, in ordine                   |
|------------|----------------------------------------------------|
| `mainfont` | Lucida Bright, Libertinus Serif                    |
| `sansfont` | Gill Sans MT, Gill Sans, TeX Gyre Heros, Noto Sans |
| `codefont` | Lucida Console, Menlo, DejaVu Sans Mono            |

</div>

Libertinus Serif e DejaVu Sans Mono sono inclusi in Typst, quindi il PDF ha sempre un carattere per il testo e uno per il codice. Typst però non include un carattere senza grazie: se nessuno di quelli dell’elenco `sansfont` è installato, titoli, didascalie e note escono in Libertinus Serif. Per evitarlo basta installarne uno gratuito, come TeX Gyre Heros o Noto Sans. Per scegliere i tuoi caratteri, indicali nell’intestazione del documento:

``` yaml
mainfont: "Libertinus Serif"
sansfont: "Source Sans 3"
codefont: "JetBrains Mono"
fontsize: 11pt
```

Un carattere indicato nel documento sostituisce l’elenco del template per quel ruolo. Per `mainfont` e `sansfont` puoi anche indicare un elenco, per avere caratteri di riserva tuoi, per esempio `mainfont: ["Minion Pro", "Libertinus Serif"]`; per `codefont` Quarto accetta un solo nome, perciò il template aggiunge sempre DejaVu Sans Mono dopo il carattere scelto: se manca, il codice resta comunque a larghezza fissa. Per il PDF i caratteri devono essere installati sul computer che compila il documento; il comando `quarto typst fonts` elenca i caratteri che Typst vede, con i nomi da usare. In HTML si usano gli stessi caratteri se chi legge li ha installati; se manca il carattere del testo, il template scarica ET Book, il carattere disegnato per i libri di Tufte.

Durante la compilazione del PDF Typst può stampare `warning: unknown font family` seguito dal nome di un carattere. L’avviso è innocuo: significa che un carattere dell’elenco non è installato, e Typst usa il successivo. Con gli elenchi predefiniti è normale sui computer senza Lucida o Gill Sans; scompare quando indichi caratteri installati.

## Impaginazione e colori in HTML

La larghezza delle colonne HTML si imposta con l’opzione `grid` di Quarto:

``` yaml
format:
  tufte-html:
    grid:
      body-width: 620px
      margin-width: 340px
```

Colori e caratteri sono definiti come variabili CSS in `_extensions/tufte/tufte.css`. Per cambiarli senza toccare l’estensione, aggiungi un tuo file CSS:

``` yaml
format:
  tufte-html:
    css: mio-stile.css
```

``` css
:root {
  --tufte-text: #222;
  --tufte-code-bg: #f4f4f4;
}
```

## Margini del PDF

I margini del PDF (1 pollice a sinistra, 3,5 pollici a destra) definiscono la colonna del testo e il margine. I margini superiore e inferiore si possono cambiare con l’opzione `margin`, ma è sconsigliato cambiare quelli laterali: note e blocchi larghi sono dimensionati su questi valori.

# Risoluzione dei problemi

**Typst stampa “unknown font family”.** Un carattere dell’elenco non è installato. L’avviso è innocuo: Typst usa il carattere successivo. Per toglierlo, imposta `mainfont`, `sansfont` e `codefont` con caratteri installati (vedi la sezione sui caratteri).

**La prima compilazione del PDF fallisce senza internet.** Typst deve scaricare una volta il pacchetto `drafting`. Collegati e compila di nuovo.

**Nel PDF le note compaiono nel testo invece che nel margine.** Manca il campo `functions` con `note` e `wideblock` nell’intestazione YAML.

**Nel PDF le note si sovrappongono.** Succede quando due note, o una nota e una citazione, cadono sulla stessa riga. Sposta una delle due con `dy` (vedi la sezione sulle note a margine) o sposta la citazione in un’altra frase.

**“pagebreaks are not allowed inside of containers” compilando un libro.** I libri richiedono Quarto 1.9 o successivo: aggiorna Quarto.

**Qualcosa manca in uno dei due formati.** Controlla se è un blocco grezzo: i blocchi `{=typst}` compaiono solo nel PDF e quelli `{=html}` solo in HTML.

**`footer-content` scritto in codice Typst.** Le versioni precedenti del template richiedevano la sintassi Typst, per esempio `` '`[testo]`{=typst}' ``. Funziona ancora, ma ora basta il testo semplice.

# Crediti e licenza

Il template è distribuito con licenza MIT. Si basa su:

- [tufte-memo](https://github.com/nogula/tufte-memo), il template Typst di Noah Gula;
- [christopherkenny/tufte](https://github.com/christopherkenny/tufte), l’estensione Quarto di Christopher T. Kenny, che include il filtro [typst-function](https://github.com/christopherkenny/typst-function);
- il pacchetto [drafting](https://typst.app/universe/package/drafting/) di Nathan Jessurun (Jessurun 2023);
- per la versione HTML, idee da [Tufte CSS](https://edwardtufte.github.io/tufte-css/) e dal suo carattere ET Book.

Il formato HTML, i libri, l’impaginazione per la stampa, la localizzazione in italiano, le guide e gli esempi sono stati sviluppati con Claude, l’assistente di intelligenza artificiale di Anthropic, che figura tra i contributor.

Rispetto all’estensione originale, questa versione aggiunge il formato HTML, i libri, l’impaginazione per la stampa, la localizzazione in italiano, il supporto per `papersize`, `number-sections` e per i riquadri delle versioni recenti di Quarto, `footer-content` e `distribution` in testo semplice, e alcune correzioni.

<div id="refs" class="references csl-bib-body hanging-indent">

<div id="ref-Jessurun2023" class="csl-entry">

Jessurun, Nathan. 2023. «drafting 0.2.0». <https://typst.app/universe/package/drafting/>.

</div>

<div id="ref-Tufte2001" class="csl-entry">

Tufte, Edward R. 2001. *Visual Display of Quantitative Information*. Second. Graphics Press.

</div>

</div>

[^1]: Il design dei libri di Tufte è opera di Howard Gralla.

[^2]: Questa è una nota a margine, numerata automaticamente.

[^3]: Una nota non numerata, utile per brevi osservazioni.

[^4]: Questa è una nota a piè di pagina normale: in fondo alla pagina nel PDF, in fondo al documento in HTML.
