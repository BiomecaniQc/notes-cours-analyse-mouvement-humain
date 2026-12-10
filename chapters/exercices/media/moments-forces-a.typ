#import "../../../common/lib.typ": *
#import "@preview/cetz:0.4.1"


// Trois forces sur un solide quelconque, moments calculés en A (disposition de
// la figure d'origine, F1 retournée verticalement pour pointer vers le haut) :
//   - F1 vers le haut et la gauche, sa ligne d'action en pointillés ;
//   - F2 verticale vers le bas, à gauche de A ;
//   - F3 dont la ligne d'action passe par A : moment nul.
// Les trois forces partent de l'horizontale passant par A.
// Moments en A (r × F) : F1 ≈ -1.2 (horaire), F2 ≈ +2.9 (direct), F3 = 0 ;
// moment résultant ≈ +1.7 (direct). F1 est presque horizontale, avec un bras
// de levier semblable à celui de F2 : son moment est visiblement plus petit. Ces valeurs fixent les bonnes réponses de
// l'exercice.
// Ce sont des forces et non des axes : les couleurs évitent le rouge (x) et le
// vert (y) et l'or (réservé au résultat) : bleu, foncé, gris neutre.

#let a = (0, 0)
#let forces = (
  // (nom, point d'application, vecteur, couleur, ancre de l'étiquette)
  ($arrow(F)_1$, (-1.55, 0), (-2.3, 0.8), palette.blue, "east"),
  ($arrow(F)_2$, (-1.3, 0), (0, -2.25), palette.dark, "east"),
  ($arrow(F)_3$, (1.0, 0), (3.2, 0), palette.neutral, "south"),
)

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ink = palette.neutral.text
  let add((ax, ay), (bx, by)) = (ax + bx, ay + by)
  let mul((ax, ay), k) = (ax * k, ay * k)

  // Solide
  catmull(
    (-2.6, 0.3),
    (-2.1, 1.1),
    (-0.5, 1.15),
    (1.0, 1.35),
    (2.6, 1.0),
    (3.1, 0.0),
    (2.7, -1.2),
    (1.0, -1.5),
    (-1.2, -1.0),
    (-2.4, -0.8),
    close: true,
    tension: 0.5,
    fill: palette.neutral.fill,
    stroke: 1pt + palette.neutral.line,
  )

  // Lignes d'action : F1 prolongée au-delà de son point d'application, F3
  // jusqu'à A
  let guide = (paint: ink, thickness: 0.7pt, dash: "dashed")
  let (_, p1, f1, _, _) = forces.at(0)
  line(p1, add(p1, mul(f1, -1.15)), stroke: guide)
  let (_, p3, _, _, _) = forces.at(2)
  line(a, p3, stroke: guide)

  // Forces
  for (name, p, f, shade, anchor) in forces {
    let paint = if shade == palette.dark { shade.fill } else { shade.line }
    line(p, add(p, f), stroke: 3pt + paint, mark: (end: "stealth", fill: paint))
    content(add(p, f), anchor: anchor, padding: 0.12, text(
      size: 18pt,
      fill: paint,
      name,
    ))
  }

  // Point A
  circle(a, radius: 0.1, fill: palette.dark.fill, stroke: none)
  content(a, anchor: "north", padding: 0.15, text(
    size: 18pt,
    weight: "bold",
  )[$A$])
})
