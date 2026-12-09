#import "../../../common/lib.typ": *
#import "@preview/cetz:0.4.1"


// Un avion vole à vitesse constante et laisse tomber un objet en t_i ; l'objet
// touche le sol quand l'avion est en t_f. Cinq trajectoires possibles (A à E)
// partent du point de largage ; toutes ont la même couleur (gris neutre) pour
// ne pas donner la réponse (E : parabole qui atterrit sous l'avion en t_f, car
// la vitesse horizontale de l'objet reste celle de l'avion). Vitesse de
// l'avion en bleu.

#let drop-height = 3 // hauteur du largage
#let landings = (
  // (nom, abscisse d'atterrissage, forme)
  ("A", -2.6, "curve"),
  ("B", -1.4, "straight"),
  ("C", 0, "straight"),
  ("D", 2.2, "straight"),
  ("E", 5.2, "curve"),
)
#let x-tf = 5.2 // position de l'avion en t_f (au-dessus de E)

// Avion vu de profil, nez vers la droite, centré en `c`
#let plane(c, shade) = {
  import cetz.draw: *
  let at((x, y)) = (c.at(0) + x, c.at(1) + y)
  let outline = (paint: shade.text, thickness: 0.7pt, join: "round")
  // Dérive
  line(at((-1.05, 0.05)), at((-1.25, 0.5)), at((-1.0, 0.5)), at((-0.65, 0.08)), close: true, fill: shade.fill, stroke: outline)
  // Fuselage
  line(
    at((-1.25, 0.08)),
    at((-1.15, -0.1)),
    at((0.75, -0.16)),
    at((1.05, -0.1)),
    at((1.2, 0.0)),
    at((1.0, 0.12)),
    at((0.7, 0.16)),
    at((-0.9, 0.16)),
    close: true,
    fill: shade.fill,
    stroke: outline,
  )
  // Hublots
  for i in range(6) {
    circle(at((-0.45 + i * 0.2, 0.05)), radius: 0.035, fill: shade.line, stroke: none)
  }
  // Aile et moteur
  line(at((-0.2, -0.08)), at((0.15, -0.08)), at((-0.25, -0.3)), at((-0.45, -0.3)), close: true, fill: shade.line.lighten(40%), stroke: outline)
  rect(at((-0.95, 0.1)), at((-0.6, 0.24)), fill: shade.line.lighten(40%), stroke: outline, radius: 2pt)
}

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ink = palette.neutral.text
  let path = palette.neutral
  let drop = (0, drop-height)

  // Sol
  line((-3.2, 0), (x-tf + 1, 0), stroke: 1pt + palette.neutral.line)

  // Trajectoires possibles
  for (name, x, shape) in landings {
    let pts = if shape == "straight" {
      (drop, (x, 0))
    } else {
      // Parabole : vitesse horizontale constante, chute accélérée
      range(0, 31).map(i => {
        let u = i / 30
        (x * u, drop-height * (1 - u * u))
      })
    }
    line(..pts, stroke: 1pt + path.line)
    circle((x, 0), radius: 0.07, fill: path.line, stroke: none)
    content((x, 0), anchor: "north", padding: 0.15, text(weight: "bold", name))
  }

  // Avion en t_i (largage) et en t_f (atterrissage de l'objet); indice i = instant
  // initial, f = instant final (l'indice 0 est réservé à l'origine)
  plane((0.1, drop-height + 0.2), palette.neutral)
  plane((x-tf + 0.1, drop-height + 0.2), palette.neutral)
  circle(drop, radius: 0.07, fill: path.line, stroke: none)
  content((0, drop-height + 0.75), anchor: "south")[$t_i$]
  content((x-tf, drop-height + 0.75), anchor: "south")[$t_f$]

  // Vitesse constante de l'avion
  line((1.4, drop-height + 0.2), (3.4, drop-height + 0.2), stroke: 2pt + palette.blue.line, mark: (
    end: "stealth",
    fill: palette.blue.line,
  ))
  content((2.4, drop-height + 0.2), anchor: "south", padding: 0.1, text(fill: palette.blue.text)[$v(t) = k$])
})
