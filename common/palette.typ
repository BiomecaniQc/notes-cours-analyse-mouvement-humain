// Palette de couleurs commune aux figures du livre.
//
// Chaque teinte propose trois nuances :
//   - fill : fond pastel (intérieur des boîtes)
//   - line : teinte soutenue (contours, flèches)
//   - text : teinte foncée (texte posé sur le fond pastel)
//
// Utilisation : `palette.green.line`, `palette.red.fill`, etc.

#let _shade(fill, line) = (fill: rgb(fill), line: rgb(line), text: rgb(line).darken(30%))

// Teintes choisies pour rester distinctes en daltonisme (protanopie,
// deutéranopie, tritanopie) : le rouge foncé et le vert clair diffèrent aussi
// par leur luminosité, seul indice que perçoivent les daltoniens rouge-vert.
#let palette = (
  green: _shade("#e3f4e1", "#66bb6a"),
  red: _shade("#fde4e1", "#7f1d1d"),
  gold: _shade("#fff4c9", "#d4a017"),
  blue: _shade("#e3e8fa", "#2f3fa0"),
  neutral: _shade("#f4f4f4", "#616161"),
  // Couleurs de catégories (ni axe, ni résultat) : après le bleu.
  // « purple » est un magenta : un violet se confond avec le bleu pour les
  // daltoniens.
  // Magenta clair et orange brûlé choisis par simulation (Machado 2009) :
  // écart minimal ΔE ≈ 24 entre toutes les paires de teintes, en vision
  // normale comme en protanopie, deutéranopie et tritanopie (avant : ≈ 10,
  // magenta/gris et or/orange en deutéranopie).
  purple: _shade("#fce4ec", "#e052b1"),
  orange: _shade("#fbe9e7", "#bd380f"),
  dark: (fill: rgb("#263238"), line: rgb("#000000"), text: white),
  shadow: black.transparentize(88%),
)
