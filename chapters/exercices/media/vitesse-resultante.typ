#import "../../../common/lib.typ": *
#import "@preview/cetz:0.4.1"


// Composantes d'une vitesse, à l'échelle : horizontale (rouge, 4 m/s) et
// verticale (verte, 3 m/s), comme les axes x et y, et la vitesse résultante
// (jaune). La couleur de la résultante est nommée dans l'énoncé. Les pointillés ferment le
// rectangle : la résultante en est la diagonale (théorème de Pythagore).

#let (vx, vy) = (4, 3) // composantes, en m/s
#let k = 0.7 // échelle (cm par m/s)

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (x, y) = (vx * k, vy * k)
  let arrow(to, paint) = line((0, 0), to, stroke: 3pt + paint, mark: (end: "stealth", fill: paint))

  // Rectangle des composantes
  let guide = (paint: palette.neutral.line, thickness: 0.7pt, dash: "dashed")
  line((x, 0), (x, y), stroke: guide)
  line((0, y), (x, y), stroke: guide)

  arrow((x, 0), palette.red.line)
  arrow((0, y), palette.green.line)
  arrow((x, y), palette.gold.line)

  // Étiquettes au milieu de chaque composante
  content((x / 2, 0), anchor: "north", padding: 0.15, text(size: 13pt, fill: palette.red.text)[#qty[#vx][m/s]])
  content((0, y / 2), anchor: "east", padding: 0.15, text(size: 13pt, fill: palette.green.text)[#qty[#vy][m/s]])
})
