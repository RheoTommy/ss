#set page(width: auto, height: auto, margin: 0pt, fill: none,
  foreground: place(bottom + right, box(width: 0pt, height: 0pt)[#metadata(none) <ss-end>]))
#let ss-math(style, eq) = context {
  set text(top-edge: "bounds", bottom-edge: "bounds")
  set par(leading: 0pt)
  let strut = box(width: 0pt, height: 1em, baseline: 25%)
  // The bottom of a zero-height inline box sits on the line's baseline.
  let marker = box(width: 0pt, height: 0pt)[#metadata(measure(strut).height) <ss-metric>]
  marker + strut + math.equation(block: false, style(eq.body))
}
