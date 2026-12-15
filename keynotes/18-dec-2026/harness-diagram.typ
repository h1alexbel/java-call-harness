#import "@preview/fletcher:0.6.0" as fletcher: diagram, node, edge

#let diagram = diagram(
  spacing: (36mm, 13mm),
  node-stroke: 1pt,
  edge-stroke: 1pt,

  // Entry
  node((0, 0), [Start], shape: "ellipse"),
  edge("-|>"),

  // Object construction
  node((0, 1), [A a = new A()]),
  edge("-|>"),

  // Branch
  node((0, 2), [$c_0 == #true$?], shape: "diamond"),

  // False branch
  node((-1, 3), [Skip]),
  edge(
    (0, 2), (-1, 3), "-|>",
    [#box(
      fill: white,
      stroke: luma(180) + 0.5pt,
      inset: 3pt,
      radius: 2pt,
    )[$c_0 = #false$]],
  ),

  // True branch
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

  // Merge
  node((0, 4), [Finish], shape: "ellipse"),
  edge((-1, 3), (0, 4), "-|>"),
  edge((1, 3), (0, 4), "-|>"),
)
