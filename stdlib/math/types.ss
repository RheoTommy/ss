import std:layout/types
enum MathFit { none shrink }

enum LatexEngine { pdflatex lualatex typst }

type LatexConfig {
  engine: LatexEngine = LatexEngine.pdflatex
  preamble: String = ""
}
