// Shared dual-target Typst template for PDF (paged) and Web (HTML) output.

#let accent = rgb("#1e3a5f")
#let muted = rgb("#4a5568")
#let rule-color = rgb("#cbd5e1")

#let doc-setup(
  title: "",
  author: "Jay Rothenberger",
  compact: false,
  body,
) = {
  set document(title: title, author: author)

  context if target() == "html" {
    html.elem("article", attrs: (class: "typst-doc"))[#body]
  } else {
    let margin = if compact {
      (x: 0.55in, y: 0.48in)
    } else {
      (x: 0.65in, y: 0.6in)
    }
    let font-size = if compact { 9.45pt } else { 10pt }
    let leading = if compact { 0.55em } else { 0.58em }

    set page(
      paper: "us-letter",
      margin: margin,
      footer: if not compact {
        context align(center, text(size: 8.5pt, fill: muted)[
          #counter(page).display("1 / 1", both: true)
        ])
      } else { none },
    )
    set text(
      font: ("Libertinus Serif", "Georgia", "Times New Roman"),
      size: font-size,
      fill: rgb("#1a202c"),
    )
    set par(
      justify: false,
      leading: leading,
      spacing: if compact { 0.52em } else { 0.6em },
    )
    set list(
      indent: 0.4em,
      body-indent: 0.45em,
      spacing: if compact { 0.32em } else { 0.35em },
      marker: text(fill: accent)[•],
    )
    show link: set text(fill: accent)
    body
  }
}

#let doc-header(
  name: "Jay Rothenberger",
  subtitle: none,
  contacts: (),
  compact: false,
) = {
  context if target() == "html" {
    html.elem("header", attrs: (class: "doc-header"))[
      #html.elem("h1", attrs: (class: "doc-name"))[#name]
      #if subtitle != none {
        html.elem("p", attrs: (class: "doc-subtitle"))[#subtitle]
      }
      #html.elem("div", attrs: (class: "doc-contacts"))[
        #for (i, item) in contacts.enumerate() {
          if i > 0 { html.elem("span", attrs: (class: "doc-sep"))[·] }
          html.elem("span", attrs: (class: "doc-contact-item"))[#item]
        }
      ]
    ]
  } else {
    align(center)[
      #text(
        size: if compact { 17pt } else { 19pt },
        weight: "bold",
        fill: accent,
      )[#name]
      #if subtitle != none {
        v(if compact { -0.15em } else { -0.1em })
        text(size: if compact { 9.5pt } else { 10.5pt }, fill: muted)[#subtitle]
      }
      #v(if compact { -0.1em } else { 0em })
      #text(size: if compact { 8.5pt } else { 9.2pt }, fill: muted)[
        #contacts.join([ #h(0.4em) | #h(0.4em) ])
      ]
    ]
    v(if compact { 0.05em } else { 0.15em })
    line(length: 100%, stroke: 0.8pt + accent)
    v(if compact { 0.25em } else { 0.4em })
  }
}

#let section(title, compact: false) = {
  context if target() == "html" {
    html.elem("h2", attrs: (class: "doc-section-title"))[#title]
  } else {
    v(if compact { 0.58em } else { 0.75em })
    block(
      width: 100%,
      breakable: false,
      sticky: true,
      inset: (bottom: 2.5pt),
      stroke: (bottom: 0.6pt + rule-color),
      below: if compact { 0.42em } else { 0.5em },
    )[
      #text(
        size: if compact { 10.5pt } else { 11pt },
        weight: "bold",
        fill: accent,
        tracking: 0.04em,
      )[#upper(title)]
    ]
  }
}

#let entry(
  left,
  right: none,
  sub-left: none,
  sub-right: none,
  compact: false,
  body: none,
) = {
  context if target() == "html" {
    html.elem("div", attrs: (class: "doc-entry"))[
      #html.elem("div", attrs: (class: "doc-row doc-row-primary"))[
        #html.elem("span", attrs: (class: "doc-primary"))[#left]
        #if right != none {
          html.elem("span", attrs: (class: "doc-meta"))[#right]
        }
      ]
      #if sub-left != none or sub-right != none {
        html.elem("div", attrs: (class: "doc-row doc-row-secondary"))[
          #if sub-left != none {
            html.elem("span", attrs: (class: "doc-secondary"))[#sub-left]
          }
          #if sub-right != none {
            html.elem("span", attrs: (class: "doc-meta"))[#sub-right]
          }
        ]
      }
      #if body != none {
        html.elem("div", attrs: (class: "doc-entry-body"))[#body]
      }
    ]
  } else {
    block(breakable: true, below: if compact { 0.54em } else { 0.75em })[
      #block(breakable: false, sticky: true, below: if body != none { 0.25em } else { 0pt })[
        #grid(
          columns: (1fr, auto),
          column-gutter: 1em,
          [*#left*],
          if right != none { text(fill: muted)[#right] } else { [] },
        )
        #if sub-left != none or sub-right != none {
          v(0.12em)
          grid(
            columns: (1fr, auto),
            column-gutter: 1em,
            if sub-left != none { emph(sub-left) } else { [] },
            if sub-right != none { text(size: 9pt, fill: muted)[#sub-right] } else { [] },
          )
        }
      ]
      #if body != none {
        body
      }
    ]
  }
}

#let year-group(year, compact: false, body) = {
  context if target() == "html" {
    html.elem("div", attrs: (class: "doc-year-group"))[
      #html.elem("h3", attrs: (class: "doc-year-label"))[#year]
      #html.elem("div", attrs: (class: "doc-year-items"))[#body]
    ]
  } else {
    v(if compact { 0.2em } else { 0.35em })
    block(breakable: false, sticky: true, below: 0.25em)[
      #text(weight: "bold", fill: accent)[#year]
    ]
    pad(left: 0.8em)[#body]
  }
}

#let pub(
  title,
  authors,
  venue: none,
  note: none,
  url: none,
  url-label: none,
) = {
  context if target() == "html" {
    html.elem("div", attrs: (class: "doc-pub"))[
      #html.elem("div", attrs: (class: "doc-pub-title"))[
        #if url != none { link(url)[#title] } else { title }
        #if venue != none {
          [ — ]
          html.elem("span", attrs: (class: "doc-pub-venue"))[#venue]
        }
        #if url != none and url-label != none {
          [ ]
          html.elem("span", attrs: (class: "doc-pub-link"))[(#link(url)[#url-label])]
        }
      ]
      #html.elem("div", attrs: (class: "doc-pub-authors"))[#authors]
      #if note != none {
        html.elem("div", attrs: (class: "doc-pub-note"))[#note]
      }
    ]
  } else {
    [
      #emph(if url != none { link(url)[#title] } else { title })#if venue != none { [, #venue] }#if url != none and url-label != none { [ (#link(url)[#url-label])] } \
      #text(size: 9.2pt, fill: muted)[#authors]#if note != none { [\ #text(size: 9pt, weight: "bold", fill: accent)[#note]] }
    ]
  }
}

#let skill-line(label, content) = {
  context if target() == "html" {
    html.elem("div", attrs: (class: "doc-skill-line"))[
      #html.elem("strong", attrs: (class: "doc-skill-label"))[#label:] #content
    ]
  } else {
    block(below: 0.3em)[*#label:* #content]
  }
}
