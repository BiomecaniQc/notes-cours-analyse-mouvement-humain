#import "../../../common/lib.typ": *
#import "../../../common/mannequin/mannequin.typ": mannequin, mannequin-points
#import "@preview/cetz:0.4.1"


// Joueuse de baseball vue de face, en position d'élan, avec
// trois vecteurs partant de son centre de masse : rouge (vertical vers le
// bas : le poids), vert (vers le bas mais incliné) et jaune (vertical vers le
// haut). Les couleurs sont nommées dans les choix de réponse de l'exercice.

#let size = 4

// Position d'élan (« windup ») : la jambe avant levée haut, cuisse à
// l'horizontale devant le corps et jambe pendante ; la jambe arrière tendue
// porte tout le poids ; les mains jointes devant la poitrine tiennent le gant ;
// le tronc se penche légèrement sur le genou et la tête regarde la cible.
#let pose = (
  global: (turn: -45deg), // corps tourné : le genou levé ressort sur le côté
  trunk: (flexion: 15deg),
  head: (rotation: 50deg),
  // Rotation choisie pour que les mains se rejoignent sans se croiser, une fois
  // le corps tourné
  shoulder-r: (flexion: 45deg, abduction: 10deg, rotation: -10deg),
  elbow-r: 110deg,
  shoulder-l: (flexion: 45deg, abduction: 10deg, rotation: -10deg),
  elbow-l: 110deg,
  hip-r: (flexion: 0deg),
  knee-r: 3deg,
  ankle-r: 3deg, // pied à plat
  hip-l: (flexion: 95deg, abduction: -10deg),
  knee-l: 100deg,
  ankle-l: 15deg,
)
#let view = (azimuth: 0deg) // vue de face

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Pied le plus bas au sol (les genoux fléchis remontent les pieds)
  let p = mannequin-points(pose: pose, size: size, sex: "female")
  let ground = calc.min(..("heel-r", "heel-l", "toe-r", "toe-l").map(k => p.at(k).at(2)))


  mannequin(
    size: size,
    origin: (0, -ground),
    view: view,
    sex: "female",
    pose: pose,
    name: "joueuse",
  )

  // Vecteurs depuis le centre de masse
  // Chaque vecteur a son propre fond léger (une large bande blanche
  // semi-transparente), pour se détacher du corps
  let vector(to, paint) = {
    let end = (rel: to, to: "joueuse.com")
    let halo = white.transparentize(35%)
    line("joueuse.com", end, stroke: (paint: halo, thickness: 9pt, cap: "round"), mark: (
      end: "stealth",
      fill: halo,
      stroke: (paint: halo, thickness: 5pt, join: "round"),
    ))
    line("joueuse.com", end, stroke: 2.4pt + paint, mark: (end: "stealth", fill: paint))
  }
  let length = 0.42 * size
  vector((0, length * 1.45), palette.gold.line) // dépasse la tête
  vector((calc.sin(15deg) * length, -calc.cos(15deg) * length), palette.green.line)
  vector((0, -length), palette.red.line)
  circle("joueuse.com", radius: 0.05, fill: palette.dark.fill, stroke: none)
})
