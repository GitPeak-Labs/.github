// Build from the repository root:
//   typst compile profile/architecture.typ profile/architecture.svg
#import "@preview/fletcher:0.5.8": diagram, node, edge

#let base = rgb("#191724")
#let surface = rgb("#26233a")
#let text-color = rgb("#e0def4")
#let subtle = rgb("#908caa")
#let love = rgb("#eb6f92")
#let gold = rgb("#f6c177")
#let rose = rgb("#ebbcba")
#let foam = rgb("#9ccfd8")
#let iris = rgb("#c4a7e7")

#set page(width: auto, height: auto, margin: 0pt, fill: none)
#set text(font: ("JetBrains Mono", "Menlo"), fill: text-color, size: 10pt)

#let card(pos, title, detail, accent, name) = node(
  pos,
  align(center, stack(
    spacing: 7pt,
    text(size: 12pt, weight: "bold", fill: accent, title),
    text(size: 8.5pt, fill: subtle, detail),
  )),
  name: name,
  width: 118pt,
  height: 52pt,
  fill: surface,
  stroke: 1.2pt + accent,
  corner-radius: 10pt,
)

#let tag(body) = text(size: 8pt, fill: text-color, body)

#let link(from, to, label, colour, ..args) = edge(
  from,
  to,
  "-|>",
  tag(label),
  stroke: 1.3pt + colour,
  label-fill: base,
  label-sep: 0pt,
  label-side: center,
  ..args,
)

#block(fill: base, radius: 18pt, inset: 26pt, diagram(
  spacing: (78pt, 54pt),

  card((0, 0), "Browser", "dashboard visitor", iris, <browser>),
  card((0, 1), "README", "image embeds", rose, <readme>),
  card((1, 1), "GitPeak", "Vercel", love, <gitpeak>),
  card((2, 0), "ghfetch", "Cloudflare Workers", gold, <ghfetch>),
  card((3, 0), "GitHub", "GraphQL + REST", foam, <github>),
  card((2, 1), "Workers KV", "cache + limits", gold, <kv>),
  card((1, 2), "Upstash Redis", "image cache + limits", love, <redis>),

  link(<browser>, <ghfetch>, "stats", iris),
  link(<browser>, <gitpeak>, "page", iris),
  link(<readme>, <gitpeak>, "SVG / PNG", rose),
  link(<gitpeak>, <ghfetch>, "stats", love),
  link(<ghfetch>, <github>, "query", gold),
  edge(<ghfetch>, <kv>, "<|-|>", stroke: 1.3pt + gold),
  edge(<gitpeak>, <redis>, "<|-|>", stroke: 1.3pt + love),
))
