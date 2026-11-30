#import "../../../common/lib.typ": *
#import "@preview/cetz:0.4.1"


// Théorème de Thalès : deux triangles rectangles emboîtés partageant l'angle θ
// en A, avec (BC) ∥ (DE). Mêmes couleurs que le triangle de trigonométrie :
// adjacent (vert), opposé (rouge), hypoténuse (or). Le petit triangle ABC est
// en teinte soutenue, le grand triangle ADE en teinte pâle.

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ink = palette.neutral.text
  let slope = 0.6
  let (xs, xl) = (4, 7)
  let a = (0, 0)
  let (c, b) = ((xs, 0), (xs, xs * slope))
  let (e, d) = ((xl, 0), (xl, xl * slope))
  let theta = calc.atan2(1, slope)

  // Remplissage léger des deux triangles
  line(a, d, e, close: true, fill: palette.neutral.fill, stroke: none)
  line(a, b, c, close: true, fill: palette.neutral.fill.darken(4%), stroke: none)

  // Angle θ (commun aux deux triangles)
  let r = 1.3
  let arc-pts = range(0, 21).map(i => {
    let t = theta * i / 20
    (r * calc.cos(t), r * calc.sin(t))
  })
  line(a, ..arc-pts, close: true, fill: palette.gold.fill, stroke: none)
  line(..arc-pts, stroke: 0.8pt + palette.gold.line)
  content(
    ((r + 0.35) * calc.cos(theta / 2), (r + 0.35) * calc.sin(theta / 2)),
    text(size: 13pt, fill: ink, $θ$),
  )

  // Angles droits
  let q = 0.35
  for x in (xs, xl) {
    line((x - q, 0), (x - q, q), (x, q), stroke: 0.8pt + ink)
  }

  // Côtés : grand triangle (pâle) puis petit triangle (soutenu) par-dessus
  let side(from, to, paint) = line(from, to, stroke: (paint: paint, thickness: 3pt, cap: "round"))
  let pale(shade) = shade.line.lighten(55%)
  side(a, e, pale(palette.green))
  side(e, d, pale(palette.red))
  side(a, d, pale(palette.gold))
  side(a, c, palette.green.line)
  side(c, b, palette.red.line)
  side(a, b, palette.gold.line)

  // Parallélisme de (BC) et (DE)
  let tick(x, y) = line((x - 0.15, y - 0.12), (x + 0.15, y + 0.12), stroke: 1pt + ink)
  for x in (xs, xl) {
    tick(x, x * slope / 2 - 0.08)
    tick(x, x * slope / 2 + 0.08)
  }

  // Sommets
  for (p, name, anchor) in (
    (a, $A$, "east"),
    (b, $B$, "south-east"),
    (c, $C$, "north"),
    (d, $D$, "south-west"),
    (e, $E$, "north"),
  ) {
    circle(p, radius: 0.07, fill: ink, stroke: none)
    content(p, anchor: anchor, padding: 0.15, text(size: 14pt, fill: ink, name))
  }
})
