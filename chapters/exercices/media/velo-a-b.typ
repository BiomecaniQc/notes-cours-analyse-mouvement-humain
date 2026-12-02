#import "../../../common/lib.typ": *
#import "../../frottements/media/cycliste-postures.typ": (
  bike, crank-c, k, wheel-r,
)
#import "@preview/cetz:0.4.1"


// Un vélo se déplace de A à B sur un axe Ox : il est en A (x = 40 m) à
// t = 7 s, puis en B (x = 100 m) à t = 10 s. Les vélos sont placés à
// l'échelle sur l'axe (repère : le pédalier) ; le début de l'axe (de 0 à
// `x-break`) est raccourci et marqué d'une coupure. Même vélo que la figure
// des postures en cyclisme.

#let m = 0.06 // cm par mètre sur l'axe
#let x-break = 20 // m : l'axe est à l'échelle à partir d'ici
#let gap = 1.5 // cm : longueur dessinée de 0 à x-break (raccourcie)
// Position à l'écran d'un point de l'axe (au-delà de la coupure)
#let screen-x(meters) = gap + (meters - x-break) * m
#let bike-scale = 0.5 // taille du vélo
#let positions = (
  (name: "A", t: 7, x: 40),
  (name: "B", t: 10, x: 100),
)

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ink = palette.neutral.text
  let x-max = screen-x(115)

  // Axe Ox et vecteur unitaire (x en rouge, comme pour les axes x, y, z)
  line((-0.4, 0), (x-max, 0), stroke: 1pt + ink)
  // Coupure : la partie de 0 à x-break n'est pas à l'échelle
  let cut = gap - 0.25
  rect((cut - 0.06, -0.12), (cut + 0.06, 0.12), fill: white, stroke: none)
  for dx in (-0.06, 0.06) {
    line((cut + dx - 0.07, -0.14), (cut + dx + 0.07, 0.14), stroke: 1pt + ink)
  }
  content((0, 0), anchor: "north-east", padding: 0.1)[$O$]
  line((0, 0), (0.9, 0), stroke: 2pt + palette.red.line, mark: (
    end: "stealth",
    fill: palette.red.line,
  ))
  content((0.9, 0), anchor: "north", padding: 0.12, text(
    fill: palette.red.text,
  )[$x$])

  for b in positions {
    let x = screen-x(b.x)
    // Vélo posé sur l'axe, pédalier à la position x
    group({
      translate((x - crank-c.at(0) * k * bike-scale, wheel-r * k * bike-scale))
      scale(bike-scale)
      bike(ground: false, rise: 1.3) // cintre à peu près à hauteur de selle (sans cycliste)
    })
    // Repère de position et étiquettes
    line((x, 0.12), (x, -0.25), stroke: 1pt + ink)
    content((x, 1.95), anchor: "south", text(
      size: 13pt,
      weight: "bold",
      b.name,
    ))
    content((x, -0.3), anchor: "north", align(left)[
      $t_#b.name = #qty[#b.t][s]$\
      $x_#b.name = #qty[#b.x][m]$
    ])
  }
})
