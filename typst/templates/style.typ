// Plantilla Typst centralizada para Informes Académicos UPC (tux-squad)

#let project(title: "", body) = {
  set document(title: title)

  set page(paper: "a4", margin: 2.2cm, header: align(right)[#text(size: 8.5pt, fill: luma(130))[Folio Document]], footer: context {
      let page_num = counter(page).get().first()
      if page_num > 1 {
        align(center, text(size: 9pt, fill: rgb("#64748b"))[
          Página #counter(page).display("1")
        ])
      }
    }, numbering: "1 / 1")

  set text(font: "Liberation Sans", size: 10pt, lang: "es", region: "PE", fill: rgb("#1E293B"))
  show raw: set text(font: "Liberation Mono")

  set par(justify: true, leading: 0.70em, spacing: 1.2em)

  // folio:theme:start
  // folio-theme: accent=#1E3A8A, heading=numbered, callout=left_bar
  set heading(numbering: "1.1")
  show heading: it => block(below: 0.7em)[#text(fill: rgb("#1E3A8A"))[#it]]
  // folio:theme:end

  // --- REGLAS PERSONALIZADAS DE JERARQUÍA (Sin romper el árbol de enlaces PDF) ---
  set heading(numbering: none)

  let current-indent() = {
    let headings = query(selector(heading).before(here()))
    let level = if headings.len() > 0 { headings.last().level } else { 1 }
    (level - 1) * 1.5em
  }

  // 1. Sangría en títulos según nivel
  show heading: it => {
    let indent = (it.level - 1) * 1.5em
    pad(left: indent, it)
  }

  // 2. Sangría en el contenido sin envolver #par directamente (evita el crash en link.rs)
  show par: set par(first-line-indent: 0pt)

  // Permitir que las figuras y tablas se dividan entre páginas sin colapsar en el pie de página
  show figure: set block(breakable: true)
  show figure.where(kind: table): set block(breakable: true)

  // 3. Sangría en tablas y figuras
  show figure: it => context {
    pad(left: current-indent(), it)
  }

  // Diseños de Tabla Estilo UPC
  set table(
    stroke: 0.4pt + rgb("#cbd5e1"),
    fill: (x, y) => if y == 0 { rgb("#1e3a8a") } else if calc.even(y) { rgb("#f8fafc") } else { rgb("#ffffff") },
    inset: (x: 6pt, y: 5pt),
  )

  show table: set text(size: 8.5pt)
  show table.cell.where(y: 0): set text(fill: white, weight: "bold", size: 9pt)

  // Diseño de Figuras e Imágenes
  set image(width: 70%)

  show figure.where(kind: image): it => [
    #align(center)[
      #block(
        stroke: 0.5pt + rgb("#e2e8f0"),
        inset: 4pt,
        radius: 4pt,
        it.body,
      )
      #if it.has("caption") [
        #v(4pt)
        #text(size: 9pt, style: "italic", fill: rgb("#64748b"))[#it.caption]
      ]
    ]
  ]

  // Formato de Índice / Tabla de Contenidos
  show outline.entry: it => {
    if it.level == 1 {
      v(0.6em)
      strong(it)
    } else {
      it
    }
  }

  // Listas
  set list(indent: 1em, marker: ([•], [–], [◦]))
  set enum(indent: 1em)

  body
}

#let callout(title: none, body) = block(width: 100%, inset: (left: 10pt, y: 8pt, right: 8pt), stroke: (left: 2.5pt + rgb("#1E3A8A")))[#if title != none [*#title*\ ] #body]

#let part-header(title) = block(
  width: 100%,
  fill: rgb("#eff6ff"),
  stroke: (left: 4pt + rgb("#1E3A8A")),
  inset: (x: 12pt, y: 10pt),
  below: 1em,
  sticky: true,
)[
  #text(size: 11pt, weight: "bold", tracking: 0.05em, fill: rgb("#1E3A8A"))[#upper(title)]
]
