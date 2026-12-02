#import "../../../common/lib.typ": *
#import "../../../common/mannequin/mannequin.typ": mannequin, mannequin-points
#import "@preview/cetz:0.4.1"


// Roue en gymnastique, vue de face (mouvement dans le plan frontal). Les
// positions reprennent celles de la figure d'origine : la roue n'est pas une
// rotation rigide du corps ; chaque membre a son propre rôle.
//   1. renversé, bassin décalé : une jambe à la verticale, l'autre lancée à
//      l'horizontale ;
//   2. appui renversé, jambes écartées de façon asymétrique ;
//   3. position symétrique de 1 : une jambe à la verticale, l'autre qui
//      descend vers le sol ;
//   4. réception debout, bras levés en V.
// Chaque image repose sur sa main ou son pied le plus bas ; les images
// anciennes sont estompées.

#let size = 3
#let step = 2.4 // déplacement horizontal entre deux images

// `roll` : rotation du corps dans le plan frontal ; abductions des épaules et
// des hanches, côté droit (r) et gauche (l)
#let frames = (
  // Les abductions sont relatives au tronc : elles compensent son inclinaison
  // pour garder une jambe à la verticale
  (roll: -160deg, shoulder: (r: 170deg, l: 160deg), hip: (r: 25deg, l: 65deg)),
  (roll: -180deg, shoulder: (r: 165deg, l: 165deg), hip: (r: 70deg, l: 30deg)),
  (roll: -200deg, shoulder: (r: 150deg, l: 170deg), hip: (r: 70deg, l: 25deg)),
  (roll: 0deg, shoulder: (r: 140deg, l: 140deg), hip: (r: 3deg, l: 3deg)),
)

#let pose(f) = (
  global: (roll: f.roll),
  shoulder-r: (abduction: f.shoulder.r),
  shoulder-l: (abduction: f.shoulder.l),
  hip-r: (abduction: f.hip.r),
  hip-l: (abduction: f.hip.l),
)

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let n = frames.len()

  // Sol
  line((-1.1, 0), ((n - 1) * step + 1.1, 0), stroke: 1pt + palette.neutral.line)

  for (i, f) in frames.enumerate() {
    let p = mannequin-points(pose: pose(f), size: size)
    // Point le plus bas (mains, pieds) posé au sol ; vue de face : écran x = -y
    let contacts = ("hand-r", "hand-l", "heel-r", "heel-l", "toe-r", "toe-l").map(k => p.at(k))
    let ground = calc.min(..contacts.map(q => q.at(2)))
    let center = -p.pelvis.at(1)
    let u = i / (n - 1)
    mannequin(
      size: size,
      origin: (i * step - center, -ground),
      view: (azimuth: 0deg),
      pose: pose(f),
      color: rgb("#5c6bc0").lighten(60% * (1 - u)),
      name: "f" + str(i),
    )
  }
})
