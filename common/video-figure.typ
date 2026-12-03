#import "@preview/cetz:0.4.1"
#import "@preview/tiaoma:0.3.0"
#import "palette.typ": palette

/// Pictogramme de caméra vidéo (corps, objectif, deux bobines, bouton lecture).
/// - width (length): Largeur du dessin.
/// -> content
#let video-camera(width: 3.5cm) = {
  let line-color = palette.blue.line
  let fill-color = palette.blue.fill
  let s = (paint: line-color, thickness: 1.2pt, join: "round")
  box(width: width, cetz.canvas(length: width / 6.2, {
    import cetz.draw: *

    // Bobines
    for (cx, r) in ((1.0, 0.75), (2.75, 0.95)) {
      let cy = 1.6 + r
      circle((cx, cy), radius: r, stroke: s, fill: fill-color)
      circle((cx, cy), radius: r * 0.22, stroke: s, fill: white)
      for k in range(3) {
        let a = 90deg + k * 120deg
        circle(
          (cx + 0.55 * r * calc.cos(a), cy + 0.55 * r * calc.sin(a)),
          radius: r * 0.16,
          stroke: s,
          fill: white,
        )
      }
    }

    // Objectif
    merge-path(close: true, stroke: s, fill: fill-color, {
      line((4.3, 0.55), (6.0, -0.1), (6.0, 1.7), (4.3, 1.05))
    })

    // Corps
    rect((0, 0), (4.3, 1.6), radius: 0.18, stroke: s, fill: fill-color)

    // Bouton lecture
    circle((2.15, 0.8), radius: 0.52, stroke: none, fill: palette.red.line)
    line(
      (1.97, 0.53),
      (2.42, 0.8),
      (1.97, 1.07),
      close: true,
      stroke: none,
      fill: white,
    )
  }))
}

/// Figure de type « Vidéo ».
///
/// Sans contenu, la figure affiche le pictogramme de caméra; si `url` est
/// fourni, un code QR est placé à droite du pictogramme (les deux sont
/// cliquables) et l'adresse est ajoutée sous la légende. Ni le code QR ni
/// l'adresse n'apparaissent dans la table des vidéos. Une étiquette se place
/// après l'appel, comme pour `figure` : `#video-figure(...)<vid:nom>`.
/// - url (str, none): Adresse de la vidéo.
/// - caption (content): Légende.
/// - qr-size (length): Côté du code QR.
/// - ..args: Contenu optionnel (remplace le pictogramme) et autres arguments
///   de `figure`.
/// -> content
#let video-figure(url: none, caption: none, qr-size: 3cm, ..args) = {
  let body = args.pos().at(0, default: video-camera())
  if url != none {
    body = grid(
      columns: 2,
      column-gutter: 1.5em,
      align: horizon,
      link(url, body), link(url, tiaoma.qrcode(url, width: qr-size)),
    )
  }

  // L'adresse est ajoutée à la légende sous l'étiquette <video-figure-url>,
  // masquée dans la table des vidéos (voir book-template/outlines.typ). La
  // fonction doit renvoyer la figure elle-même (pas de `show` ni de bloc
  // autour) pour qu'une étiquette `<vid:...>` placée après l'appel s'y
  // attache; le cadre doré est appliqué par le gabarit
  // (`show figure.where(kind: "video")`).
  if url != none and caption != none {
    // En français, le gabarit insère une espace fine avant « : ; ? ! »; on
    // l'annule ici pour que l'adresse s'affiche telle quelle.
    let shown = context {
      let undo = if text.lang == "fr" {
        h(-measure(text(sym.space.nobreak.narrow)).width)
      }
      url
        .clusters()
        .map(c => if c in (":", ";", "?", "!") { undo + c } else { c })
        .join()
    }
    caption = [#caption#[#linebreak()#text(size: 0.8em, hyphenate: false, link(url, shown))]<video-figure-url>]
  }

  figure(
    kind: "video",
    supplement: "Vidéo",
    caption: caption,
    ..args.named(),
    body,
  )
}
