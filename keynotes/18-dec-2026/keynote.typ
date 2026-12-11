// # SPDX-FileCopyrightText: Copyright (c) 2026 Aliaksei Bialiauski
// # SPDX-License-Identifier: MIT
#import "@preview/touying:0.8.1": *
#import themes.simple: *
#import "theme.typ": *

#let title = "Generation of Method Call Harnesses"
#let subtitle = "for Static Analysis of Java Programs"
#let author = "Белявский Алексей Вадимович"
#let institution = "Факультет компьютерных наук, НИУ ВШЭ"
#let year = 2026
#show: simple-theme.with(
  aspect-ratio: "16-9",
  config-colors(
    primary: accent,
    secondary: muted,
  ),
  config-info(
    title: [#title],
    subtitle: [#subtitle],
    author: [#author],
    date: [#year],
    institution: [#institution]
  )
)

#title-slide[
  = #title

  #subtitle

  #author

  Научный руководитель: Бородин Алексей Евгеньевич

  #institution

  #year
]
