#import "../../../common/lib.typ": *
#import "@preview/cetz:0.4.1"


// La trampoliniste en position carpée, sur un repère (image de l'exercice).
// Même démarche que l'exemple du chapitre « Géométrie des masses »
// (trampoliniste.typ) : modèle à trois segments et table de Winter.
//   - membres inférieurs (MI) : hanche → cheville, CM à 0.447, masse 2 × 0.161
//   - tête-cou-tronc (TT) : épaule → hanche, CM à 0.66, masse 0.578
//   - membres supérieurs (MS) : épaule → poignet, CM à 0.53, masse 2 × 0.05
//
// Coordonnées en pixels de l'image d'origine (486 × 355 px, origine en haut à
// gauche, y vers le bas). Les centres articulaires sont lus sur le dessin.

#let _source = (width: 486, height: 355)
#let _origin = (10, 345) // origine du repère tracé sur l'image

// Centres articulaires (estimés sur le dessin)
#let _hip = (115, 260)
#let _shoulder = (190, 130)
#let _ankle = (366, 84) // malléole latérale, au centre du membre (au niveau des bras)
#let _wrist = (382, 72) // à la base de la main

#let _lerp(a, b, r) = a.zip(b).map(((u, v)) => u + r * (v - u))
#let _segments = (
  // (nom, origine, extrémité, position relative du CM, masse relative)
  ("MI", _hip, _ankle, 0.447, 2 * 0.161),
  ("TT", _shoulder, _hip, 0.66, 0.578),
  ("MS", _shoulder, _wrist, 0.53, 2 * 0.05),
)
#let _coms = _segments.map(((name, from, to, r, m)) => (name: name, pos: _lerp(from, to, r), mass: m))
#let _total-mass = _coms.map(c => c.mass).sum()
#let _com = (0, 1).map(k => _coms.map(c => c.mass * c.pos.at(k)).sum() / _total-mass)

// Segments : orange (étapes de calcul); centres de masse segmentaires : bleu; centre de masse
// du corps (résultat) : or; projections : x en rouge, y en vert.
#let _segment-color = palette.orange.line // étapes de calcul (segments)
#let _com-color = palette.blue.line
#let _global-color = palette.gold.line
#let _x-color = palette.red.line
#let _y-color = palette.green.line

/// Dessine l'image à la largeur `width` (longueur ou pourcentage de la largeur
/// disponible), puis les annotations `draw(p)`, où `p(x, y)` convertit des
/// pixels de l'image en coordonnées du canevas.
///
/// La ligne de base est placée en haut de l'image : dans une liste numérotée
/// (les réponses), le numéro s'aligne ainsi avec le haut de la figure et non
/// avec son bas.
#let _annotated(width, draw: p => ()) = layout(size => {
  let relative = 0% + width + 0pt // toujours une longueur relative (% et longueur)
  let w = relative.ratio * size.width + relative.length.to-absolute()
  let px = w / _source.width
  let p((x, y)) = (x, -y)
  box(width: w, height: _source.height * px, baseline: 100% - 0.8em, place(top + left, cetz.canvas(length: px, {
    import cetz.draw: *
    content((0, 0), anchor: "north-west", image("trampoliniste-carpe.png", width: _source.width * px))
    draw(p)
  })))
})

/// Image vierge, pour l'énoncé.
#let carpe-vierge(width: 70%) = _annotated(width)

/// Réponse : segments orientés vers l'extrémité distale, centres de masse
/// segmentaires (bleu) et centre de masse du corps (or), avec ses projections
/// sur les axes.
#let carpe-reponse(width: 70%) = _annotated(width, draw: p => {
  import cetz.draw: *
  for (name, from, to, r, m) in _segments {
    line(p(from), p(to), stroke: 2pt + _segment-color, mark: (end: "stealth", fill: _segment-color, scale: 0.8))
  }
  for c in _coms {
    circle(p(c.pos), radius: 7, fill: _com-color, stroke: 1.2pt + white)
    // TT à gauche, pour laisser la place à G
    let anchor = if c.name == "TT" { "east" } else { "south-west" }
    content(p(c.pos), anchor: anchor, padding: 6, box(
      fill: white.transparentize(15%),
      inset: 2pt,
      radius: 2pt,
      text(size: 12pt, fill: _com-color, weight: "bold", c.name),
    ))
  }
  // Centre de masse du corps et projections
  // Chaque trait prend la couleur de la coordonnée qu'il indique sur l'axe :
  // trait horizontal → y (vert); trait vertical → x (rouge)
  let style(paint) = (paint: paint, thickness: 1pt, dash: "dashed")
  line(p(_com), p((_origin.at(0), _com.at(1))), stroke: style(_y-color))
  line(p(_com), p((_com.at(0), _origin.at(1))), stroke: style(_x-color))
  circle(p(_com), radius: 9, fill: _global-color, stroke: 1.5pt + white)
  content(p(_com), anchor: "north-west", padding: 7, box(
    fill: white.transparentize(15%),
    inset: 2pt,
    radius: 2pt,
    text(size: 13pt, weight: "bold", fill: palette.gold.text)[$G$],
  ))
})
