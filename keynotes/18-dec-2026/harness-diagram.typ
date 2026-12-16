// # SPDX-FileCopyrightText: Copyright (c) 2026 Aliaksei Bialiauski
// # SPDX-License-Identifier: MIT
#import "@preview/fletcher:0.6.0" as fletcher: diagram, node, edge

#let diagram = diagram(
  spacing: (36mm, 8mm),
  node-stroke: 1pt,
  edge-stroke: 1pt,

  // Entry
  node((0, 0), [Start], shape: "ellipse"),
  edge("-|>"),

  // Object construction
  node((0, 1), [A a = new A()]),
  edge("-|>"),

  // First condition
  node((0, 2), [$c_0 == #true$?], shape: "diamond"),

  // First branch: foo()
  node((-1, 3), [Skip foo()]),
  edge(
    (0, 2), (-1, 3), "-|>",
    [#box(
      fill: white,
      stroke: luma(180) + 0.5pt,
      inset: 3pt,
      radius: 2pt,
    )[$c_0 = #false$]],
  ),

  node((1, 3), [a.foo()]),
  edge(
    (0, 2), (1, 3), "-|>",
    [#box(
      fill: white,
      stroke: luma(180) + 0.5pt,
      inset: 3pt,
      radius: 2pt,
    )[$c_0 = #true$]],
  ),

  // Second condition (merge of first branches)
  node((0, 4), [$c_1 == #true$?], shape: "diamond"),
  edge((-1, 3), (0, 4), "-|>"),
  edge((1, 3), (0, 4), "-|>"),

  // Second branch: bar()
  node((-1, 5), [Skip bar()]),
  edge(
    (0, 4), (-1, 5), "-|>",
    [#box(
      fill: white,
      stroke: luma(180) + 0.5pt,
      inset: 3pt,
      radius: 2pt,
    )[$c_1 = #false$]],
  ),

  node((1, 5), [a.bar()]),
  edge(
    (0, 4), (1, 5), "-|>",
    [#box(
      fill: white,
      stroke: luma(180) + 0.5pt,
      inset: 3pt,
      radius: 2pt,
    )[$c_1 = #true$]],
  ),

  // Finish (merge of second branches)
  node((0, 6), [Finish], shape: "ellipse"),
  edge((-1, 5), (0, 6), "-|>"),
  edge((1, 5), (0, 6), "-|>"),
)
