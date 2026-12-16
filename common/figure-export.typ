// Figure export mode, used by scripts/main-export-figures.py.
//
// Enabled with `--input figure-export=true`; otherwise `figure-export` changes
// nothing. When enabled, every figure of the document is recorded as it is
// shown in the text (its body, with the width available at that spot), then
// laid out again on a page of its own, fitted to it. Each of these pages
// carries a `<figure-export>` metadata (chapter, kind, number, label) so the
// script knows which pages to export and how to name them.
//
// These pages are placed before the document (right after the title page),
// although the figures are only known at its end: their page numbers then do
// not depend on the layout of the document, so the script can list them with a
// fast compilation (`mannequin-render=none`) and export them with the real one.
//
// Exporting the figures from the document itself, rather than compiling each
// file of `media/` alone, avoids:
// - exporting files that are not figures (shared data, parts of a figure);
// - losing what the text does to a figure (size, parameters, added elements).

#let _enabled = sys.inputs.at("figure-export", default: "false") == "true"
#let _margin = float(sys.inputs.at("figure-export-margin", default: "5")) * 1pt
#let _transparent = sys.inputs.at("figure-export-transparent", default: "false") == "true"

#let _figures = state("figure-export", ())

/// Marks the start of a chapter, so the exported figures can be named after it.
/// - name (str): The folder of the chapter, in `chapters/`.
/// -> content
#let figure-export-chapter(name) = [#metadata(name)<figure-export-chapter>]

/// Show rule enabling the export mode: `#show: figure-export`.
/// - body (content): The whole document.
/// -> content
#let figure-export(body) = {
  if not _enabled { return body }

  show figure: it => {
    it
    layout(size => context {
      // Only the figures of the document: not those of the export pages
      if query(selector(<figure-export-end>).before(here())).len() == 0 { return }
      let chapter = query(selector(<figure-export-chapter>).before(here()))
      let figure = (
        body: it.body,
        width: size.width,
        chapter: if chapter.len() > 0 { chapter.last().value } else { "" },
        kind: if type(it.kind) == str { it.kind } else { repr(it.kind) },
        number: it.counter.get().last(),
        label: if it.has("label") { str(it.label) },
      )
      _figures.update(figures => figures + (figure,))
    })
  }

  context for figure in _figures.final() {
    page(
      width: auto,
      height: auto,
      margin: _margin,
      fill: if _transparent { none } else { white },
      header: none,
      footer: none,
      background: none,
      foreground: none,
      {
        let info = figure
        let _ = info.remove("body")
        let _ = info.remove("width")
        [#metadata(info)<figure-export>]
        // Centered, as in a figure of the document
        block(width: measure(figure.body, width: figure.width).width, align(center, figure.body))
      },
    )
  }
  [#metadata(none)<figure-export-end>]

  body
}
