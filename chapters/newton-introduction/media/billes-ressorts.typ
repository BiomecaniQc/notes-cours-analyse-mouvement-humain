#import "../../../common/lib.typ": *
#import "@preview/cetz:0.4.1"


// Expérience de la seconde loi de Newton : trois ressorts identiques, posés
// verticalement et comprimés de la même longueur, lancent vers le haut trois
// billes de masses différentes. Le ressort exerce la même force sur chaque
// bille (pour une même compression) : la plus légère accélère le plus et
// monte le plus haut. Chaque ressort repose sur un socle de hauteur adaptée
// pour que les centres des billes soient alignés.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ink = palette.neutral.text
  let ground = 0
  let free-length = 2.4 // longueur à vide du ressort
  let compressed = 1.2 // longueur comprimée (identique pour les trois)
  let spacing = 2.6

  // Sol
  line((-1.1, ground), (2 * spacing + 1.1, ground), stroke: 1pt + ink)
  for i in range(29) {
    let x = -1.0 + i * 0.25
    line((x, ground), (x - 0.2, ground - 0.2), stroke: 0.5pt + ink.transparentize(40%))
  }

  let guide = (paint: ink.transparentize(45%), thickness: 0.6pt, dash: "dashed")
  let max-radius = 0.9 // rayon de la plus grosse bille (hauteur des socles)

  // Socle, puis ressort comprimé (zigzag) surmonté d'un plateau. Repères de
  // longueur à vide et comprimée, identiques pour les trois ressorts.
  let spring(x, foot, labels: false) = {
    if foot > 0 {
      rect((x - 0.6, ground), (x + 0.6, foot), fill: palette.neutral.fill.darken(10%), stroke: 0.8pt + palette.neutral.line)
    }
    for (h, name) in ((free-length, [à vide]), (compressed, [comprimé])) {
      line((x - 0.85, foot + h), (x + 0.85, foot + h), stroke: guide)
      if labels { content((x + 0.9, foot + h), anchor: "west", text(size: 9pt, fill: ink, name)) }
    }
    let n = 8
    let half-w = 0.35
    let base = foot + 0.1
    let top = foot + compressed - 0.08
    let pts = ((x, foot), (x, base))
    for i in range(n) {
      let y = base + (i + 0.5) * (top - base) / n
      pts.push((x + if calc.even(i) { half-w } else { -half-w }, y))
    }
    pts.push((x, top))
    line(..pts, stroke: (paint: palette.dark.line, thickness: 1.2pt, join: "round"))
    rect((x - 0.55, top), (x + 0.55, foot + compressed), fill: palette.dark.fill, stroke: none)
  }

  // Billes : même matière, rayons différents donc masses différentes
  let marble(x, foot, radius, shade, label) = {
    let c = (x, foot + compressed + radius)
    circle(c, radius: radius, fill: gradient.radial(shade.fill, shade.line, shade.text, center: (35%, 35%), radius: 75%), stroke: 0.6pt + shade.text)
    content((x - radius, c.at(1)), anchor: "east", padding: 0.12, text(size: 11pt, fill: shade.text, label))
    // Jusqu'où monte-t-elle? (flèches alignées, au-dessus du repère à vide)
    let up = (paint: shade.line, thickness: 1.4pt, dash: "dotted")
    line((x, max-radius + free-length + 0.2), (x, 5.0), stroke: up, mark: (end: "stealth", fill: shade.line, stroke: shade.line, scale: 0.8))
    content((x, 5.05), anchor: "south", text(size: 13pt, weight: "bold", fill: shade.text)[?])
  }

  for (i, (radius, shade, label)) in (
    (0.9, palette.blue, $m_1$),
    (0.45, palette.purple, $m_2$),
    (0.22, palette.orange, $m_3$),
  ).enumerate() {
    let x = i * spacing
    let foot = max-radius - radius // centres des billes alignés
    spring(x, foot, labels: i == 2)
    marble(x, foot, radius, shade, label)
  }
})
