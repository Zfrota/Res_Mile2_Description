// Shared table layouts for the use case files.
#let uc-info(..rows) = {
  set text(size: 10pt)
  set par(justify: false)
  table(
    columns: (auto, 1fr),
    align: (left + top, left + top),
    inset: 6pt,
    stroke: 0.5pt + gray,
    fill: (x, _) => if x == 0 { luma(240) },
    ..rows,
  )
}

#let uc-flow(caption, ..rows) = figure(
  kind: table,
  caption: caption,
  {
    set text(size: 10pt)
    set par(justify: false)
    table(
      columns: (1fr, 1fr),
      align: (left + top, left + top),
      inset: 6pt,
      stroke: 0.5pt + gray,
      fill: (_, y) => if y == 0 { luma(230) },
      table.header([*Actor*], [*System*]),
      ..rows,
    )
  },
)
#let uc-flow2(caption, actor: "Actor", ..rows) = figure(
  kind: table,
  caption: caption,
  {
    set text(size: 10pt)
    set par(justify: false)
    table(
      columns: (auto, 1fr, 1.4fr),
      align: (center + top, left + top, left + top),
      inset: 6pt,
      stroke: 0.5pt + gray,
      fill: (_, y) => if y == 0 { luma(230) },
      table.header([*Step*], [*Actor (#actor)*], [*System*]),
      ..rows,
    )
  },
)
      ..rows,
    )
  },
)
