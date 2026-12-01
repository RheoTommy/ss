]
#context {
  let scaled(length) = str(int(calc.round(length.pt() * 65536)))
  let ends = query(<ss-end>)
  let markers = query(<ss-metric>)
  assert.eq(markers.len(), ends.len(), message: "each ss fragment must fit one page")
  let records = markers.map(m => {
    if m.value == none { return "body" }
    let baseline = m.location().position()
    let edge = ends.at(baseline.page - 1).location().position()
    (edge.x, baseline.y, edge.y - baseline.y, m.value, 0pt).map(scaled).join(",")
  })
  asset("main.ssm", records.join("\n"))
}
