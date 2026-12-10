#import "../../../common/lib.typ": *
#import "../../../common/mannequin/mannequin.typ": mannequin, mannequin-points
#import "@preview/cetz:0.4.1"


// Coureuse en phase d'accélération, vue de profil (vers la gauche, comme la
// figure d'origine) : tronc penché vers l'avant, jambe d'appui tendue derrière
// le corps (pied au sol), jambe avant fléchie et levée, bras opposés aux
// jambes. La réaction verticale du sol (1000 N) part de la pointe du pied
// d'appui. Force normale verticale (donnée de l'énoncé, le long de l'axe y) :
// vecteur en vert.

#let size = 4
#let lean = 25deg // inclinaison du corps vers l'avant

// Le corps entier s'incline (`global.pitch`) ; les angles des cuisses sont
// donnés par rapport à la verticale (positif : vers l'avant)
#let pose = (
  global: (pitch: lean),
  head: -15deg,
  // Jambe arrière (d'appui) : tendue, pied en extension
  hip-r: lean - 35deg,
  knee-r: 10deg,
  ankle-r: -25deg,
  // Jambe avant : cuisse levée vers l'avant, genou fléchi
  hip-l: lean + 70deg,
  knee-l: 115deg,
  ankle-l: 20deg,
  // Bras opposés aux jambes, coudes fléchis
  shoulder-r: 65deg,
  elbow-r: 100deg,
  shoulder-l: -60deg,
  elbow-l: 100deg,
)
#let view = (azimuth: 90deg) // regarde vers la gauche

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let p = mannequin-points(pose: pose, size: size, sex: "female")
  // Vue de profil vers la gauche : écran x = -x (antérieur vers la gauche)
  let flat(q) = (-q.at(0), q.at(2))
  let ground = calc.min(p.toe-r.at(2), p.heel-r.at(2))
  let origin = (0, -ground)
  let toe = (flat(p.toe-r).at(0), flat(p.toe-r).at(1) - ground)

  // Sol
  line((toe.at(0) - 3.2, 0), (toe.at(0) + 0.8, 0), stroke: 1pt + palette.neutral.line)

  mannequin(size: size, origin: origin, view: view, pose: pose, sex: "female", color: rgb("#5c6bc0").lighten(25%))

  // Poussée verticale au sol, depuis la pointe du pied d'appui
  let force = palette.green
  let top = (toe.at(0), 1.0 * size)
  line(toe, top, stroke: 2.6pt + force.line, mark: (end: "stealth", fill: force.line))
  content(top, anchor: "east", padding: 0.15, text(size: 13pt, fill: force.text)[#qty[1000][N]])
})
