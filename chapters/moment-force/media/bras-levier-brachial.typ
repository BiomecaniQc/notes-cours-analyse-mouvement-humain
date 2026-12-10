#import "../../../common/lib.typ": *
#import "@preview/cetz:0.4.1"


// Effet du bras de levier sur la force musculaire (levier inter-moteur) :
// deux personnes tiennent le même cube, avant-bras à l'horizontale. Seul le
// point d'insertion du brachial change (24 mm ou 44 mm du coude); le bras de
// levier résistant est de 30 cm. Échelle : 1 unité = 10 cm (tout est à l'échelle).

#let resistance-arm = 3.0 // 30 cm

/// Personnage tenant une charge, avant-bras à l'horizontale (levier inter-moteur).
/// Réutilisé par l'exercice sur le biceps (exercices/media/levier-biceps.typ).
///
/// - insertion-mm (int): distance coude - insertion du muscle (mm).
/// - force (content): étiquette de la force musculaire.
/// - load (content): étiquette du poids de la charge.
/// - insertion-label (auto|content): cote de l'insertion (auto : en mm).
/// - resistance-label (content): cote du bras de levier résistant.
/// - pivot-label (none|content): nom du pivot (coude).
/// - object (str): charge tenue, `"cube"` ou `"ball"`.
/// - vertical-force (bool): place l'épaule pour que la force musculaire soit
///   verticale (origine du muscle à l'aplomb de son insertion) ; le tronc reste
///   droit, le coude passe derrière lui et l'avant-bras horizontal passe
///   derrière le tronc.
/// - label-fill (color): fond des étiquettes, assorti au fond de la page ou de
///   l'encadré où la figure est placée.
/// -> content
#let subject(
  insertion-mm,
  force: $arrow(F)$,
  load: $arrow(P)$,
  insertion-label: auto,
  resistance-label: qty[30][cm],
  pivot-label: none,
  object: "cube",
  vertical-force: false,
  label-fill: luma(235),
) = cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let ink = palette.neutral.text
  let d = insertion-mm / 100 // en unités (10 cm)
  let elbow = (0, 0)
  let hand = (resistance-arm, 0)
  let stick = (paint: ink, thickness: 2.6pt, cap: "round", join: "round")

  // Personnage en bâtons, debout, regard vers la droite
  // Proportions réelles (bras et avant-bras ≈ 30 cm) : on ne montre que le
  // haut du corps, coupé aux hanches
  // L'origine du muscle est sur l'humérus, aux 3/5 de l'épaule vers le coude
  // (fraction 0.42 depuis le coude)
  let origin-ratio = 0.42
  // Avec `vertical-force`, l'origine est à l'aplomb de l'insertion : l'épaule
  // est en avant du coude (humérus de 30 cm) et le tronc, droit, passe par
  // l'épaule; le coude est donc derrière le tronc.
  let shoulder = if vertical-force {
    let sx = d / origin-ratio
    (sx, calc.sqrt(9 - sx * sx))
  } else { (-0.76, 3.0) } // sur le tronc
  let trunk-x = shoulder.at(0)
  let draw-trunk() = {
    if vertical-force {
      // Tronc droit, dessiné par-dessus l'avant-bras (qui passe derrière), avec
      // un liseré blanc pour marquer le croisement
      let top = shoulder.at(1) + 0.75
      line((trunk-x, -2.4), (trunk-x, top), stroke: (
        ..stick,
        paint: white,
        thickness: 6pt,
      ))
      line((trunk-x, -2.4), (trunk-x, top), stroke: stick) // tronc et cou
      circle((trunk-x, top + 1.0), radius: 1.0, fill: white, stroke: stick) // tête
    } else {
      circle((-0.75, 4.75), radius: 1.0, fill: white, stroke: stick) // tête
      line((-0.75, 3.75), (-0.75, 3.2), stroke: stick) // cou
      line((-0.75, 3.2), (-0.9, -2.4), stroke: stick) // tronc
    }
  }
  if not vertical-force { draw-trunk() }
  line(shoulder, elbow, hand, stroke: stick) // bras (humérus) et avant-bras
  // Origine du brachial : sur l'humérus, aux 3/5 de l'épaule vers le coude
  let origin = (shoulder.at(0) * origin-ratio, shoulder.at(1) * origin-ratio)

  // Brachial : de l'humérus à l'insertion sur l'avant-bras
  line(origin, (d, 0.02), stroke: (
    paint: palette.red.line.lighten(55%),
    thickness: 6pt,
    cap: "round",
  ))

  // Charge tenue dans la main : cube de 10 cm de côté ou ballon
  let side = 1.0
  if object == "ball" {
    circle(
      (hand.at(0), 0.05 + side / 2),
      radius: side / 2,
      fill: palette.neutral.fill.darken(10%),
      stroke: 1pt + palette.neutral.line,
    )
  } else {
    rect(
      (hand.at(0) - side / 2, 0.05),
      (hand.at(0) + side / 2, 0.05 + side),
      fill: palette.neutral.fill.darken(10%),
      stroke: 1pt + palette.neutral.line,
    )
  }

  // Forces : force musculaire le long du muscle, poids du cube
  let (mx, my) = (origin.at(0) - d, origin.at(1))
  let n = calc.sqrt(mx * mx + my * my)
  let u = (mx / n, my / n)
  line(
    (d, 0),
    (d + 1.5 * u.at(0), 1.5 * u.at(1)),
    stroke: 2.6pt + palette.red.line,
    mark: (
      end: "stealth",
      fill: palette.red.line,
      stroke: palette.red.line,
      scale: 1.2,
    ),
  )
  let force-tip = (d + 1.5 * u.at(0), 1.5 * u.at(1))
  let c = (hand.at(0), 0.05 + side / 2)
  line(c, (hand.at(0), -1.6), stroke: 2.6pt + palette.blue.line, mark: (
    end: "stealth",
    fill: palette.blue.line,
    stroke: palette.blue.line,
    scale: 1.2,
  ))
  content((hand.at(0), -1.6), anchor: "north", padding: 0.1, text(
    size: 13pt,
    fill: palette.blue.text,
    load,
  ))

  if vertical-force { draw-trunk() }

  // Coude (pivot)
  circle(elbow, radius: 0.12, fill: palette.dark.fill, stroke: 1pt + white)
  if pivot-label != none {
    content(elbow, anchor: "south-east", padding: 0.15, text(
      size: 13pt,
      weight: "bold",
      pivot-label,
    ))
  }

  // Bras de levier
  let guide = (paint: ink.transparentize(50%), thickness: 0.6pt, dash: "dotted")
  for x in (0, d) { line((x, 0), (x, -0.95), stroke: guide) }
  // Étiquette à droite pour la petite cote, au-dessus du milieu pour la grande
  // Étiquettes sur fond gris clair : elles priment sur le tronc et le muscle
  // (légèrement transparent pour deviner le corps qui passe derrière;
  // bords du texte aux limites des glyphes : les indices restent dans le fond)
  let tag(body) = box(
    fill: label-fill.transparentize(10%),
    inset: (x: 2pt, y: 1.5pt),
    radius: 2pt,
    {
      set text(top-edge: "bounds", bottom-edge: "bounds")
      body
    },
  )
  let dim(x1, y, shade, label, beside: false) = {
    line((0, y), (x1, y), stroke: 1pt + shade.line, mark: (
      start: "stealth",
      end: "stealth",
      fill: shade.line,
      stroke: shade.line,
      scale: 0.5,
    ))
    if beside {
      content((x1, y), anchor: "west", padding: 0.1, tag(text(
        size: 11pt,
        fill: shade.text,
        label,
      )))
    } else {
      content((x1 / 2, y), anchor: "north", padding: 0.08, tag(text(
        size: 11pt,
        fill: shade.text,
        label,
      )))
    }
  }
  let insertion-label = if insertion-label == auto {
    qty[#insertion-mm][mm]
  } else { insertion-label }
  dim(d, -0.4, palette.red, insertion-label, beside: true)
  dim(resistance-arm, -0.85, palette.blue, resistance-label)

  // Étiquette de la force musculaire, en dernier pour rester visible
  content(force-tip, anchor: "south", padding: 0.08, tag(text(
    size: 13pt,
    fill: palette.red.text,
    force,
  )))
})

#grid(
  columns: 2,
  column-gutter: 3em,
  // Force musculaire perpendiculaire à l'avant-bras : 24 et 44 mm sont alors
  // exactement les bras de levier (distance perpendiculaire à la droite d'action)
  subject(24, vertical-force: true), subject(44, vertical-force: true),
)
