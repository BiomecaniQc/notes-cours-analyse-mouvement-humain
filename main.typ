#import "common/lib.typ": *
#import "common/figure-export.typ": figure-export, figure-export-chapter

// `config` provient de common/config.typ (voir configs/default.toml)

#show: biomecaniqc-book.with(
  title: config.title,
  lang: "fr",
  show-page-numbering: true,
  authors: (
    Author("Mickaël Begon", affiliations: "Université de Montréal"),
    Author("Benjamin Michaud", affiliations: "Université de Sherbrooke"),
  ),
  date: datetime(year: 2026, month: 12, day: 1),
  watermark-text: config.watermark,
  chapter-on-same-page: config.chapter-on-same-page,
)

// Only with `--input figure-export=true` (see scripts/main-export-figures.py)
#show: figure-export

#outlines()

#for chapter in config.at("chapters-to-include", default: ()) {
  figure-export-chapter(chapter)
  include path("chapters/" + chapter + "/main.typ")
}


#let annex-list = config.at("annexes-to-include", default: ())
#if annex-list.len() > 0 [
  #show: annexes
  #for chapter in annex-list {
    figure-export-chapter(chapter)
    include path("chapters/" + chapter + "/main.typ")
  }
]
