return {
  s({ trig = "iff", dscr = "iff" }, {
    t("\\Leftrightarrow"),
    i(0),
  }),
  s({ trig = "ot", dscr = "Tensor Product \\otimes" }, {
    t("\\otimes"),
    i(0),
  }),
  s({ trig = "imp", dscr = "implies" }, {
    t("\\Rightarrow"),
    i(0),
  }),

  s({ trig = "k0", dscr = "Ket |0⟩" }, {
    t("\\ket{0}"),
    i(0),
  }),
  s({ trig = "real", dscr = "real numbers 1d" }, {
    t("\\mathbb{R}"),
    i(0),
  }),
  s({ trig = "real2", dscr = "real numbers 2d" }, {
    t("\\mathbb{R}^2"),
    i(0),
  }),
  s({ trig = "real3", dscr = "real numbers 3d" }, {
    t("\\mathbb{R}^3"),
    i(0),
  }),
  s({ trig = "k1", dscr = "Ket |1⟩" }, {
    t("\\ket{1}"),
    i(0),
  }),
  s({ trig = "b0", dscr = "Bra ⟨0|" }, {
    t("\\bra{0}"),
    i(0),
  }),
  s({ trig = "b1", dscr = "Bra ⟨1|" }, {
    t("\\bra{1}"),
    i(0),
  }),
  s({ trig = "ran", dscr = "rangle ⟩ \\rangle" }, {
    t("\\rangle"),
    i(0),
  }),
  s({ trig = "lan", dscr = "langle ⟨ \\langle" }, {
    t("\\langle"),
    i(0),
  }),
  s({ trig = "kt", dscr = "Ket |0⟩" }, {
    t("\\ket{"),
    i(1, "x"),
    t("}"),
    i(0),
  }),
  s({ trig = "br", dscr = "Ket |0⟩" }, {
    t("\\bra{"),
    i(1, "x"),
    t("}"),
    i(0),
  }),
  s({ trig = "al", dscr = "Ket |0⟩" }, {
    t("\\alpha"),
    i(0),
  }),
  s({ trig = "bt", dscr = "Ket |0⟩" }, {
    t("\\beta"),
    i(0),
  }),
  s({ trig = "ep", dscr = "epsilon" }, {
    t("\\epsilon"),
    i(0),
  }),
  s({ trig = "vep", dscr = "epsilon varient" }, {
    t("\\varepsilon"),
    i(0),
  }),
  s({ trig = "cd", dscr = "cdot" }, {
    t("\\cdot"),
    i(0),
  }),
  s({ trig = "rl", dscr = "\\left[ and \\right]" }, {
    t("\\left["),
    i(1, "x"),
    t("\\right]"),
    i(0),
  }),

  s({ trig = "where", dscr = "where vars" }, {
    t({ "> Where:  ", "> $" }),
    i(1, "var"),
    t("$ : "),
    i(2, "def"),
    t({ "  " }),
    i(0),
  }),
  s({ trig = "we", dscr = "where entry" }, {
    t({ "> $" }),
    i(1, "var"),
    t("$ : "),
    i(2, "def"),
    t({ "  " }),
    i(0),
  }),

  -- math
  s({ trig = "ap", dscr = "Appox equal to \\approx" }, {
    t("\\approx"),
    i(0),
  }),
  s({ trig = "brac", dscr = "auto size bracked \\left( \\right)" }, {
    t("\\left("),
    i(1, "input"),
    t("\\right)"),
    i(0),
  }),
  s({ trig = "partt", dscr = "differentiate resp t" }, {
    t("\\frac{\\partial "),
    i(1, "input"),
    t("}{\\partial t}"),
    i(0),
  }),
  s({ trig = "partx", dscr = "differentiate resp x" }, {
    t("\\frac{\\partial "),
    i(1, "input"),
    t("}{\\partial x}"),
    i(0),
  }),
  s({ trig = "ppartt", dscr = "differentiate resp t" }, {
    t("\\frac{\\partial^2 "),
    i(1, "input"),
    t("}{\\partial t^2}"),
    i(0),
  }),
  s({ trig = "ppartx", dscr = "differentiate resp x" }, {
    t("\\frac{\\partial^2 "),
    i(1, "input"),
    t("}{\\partial x^2}"),
    i(0),
  }),
  s({ trig = "sum", dscr = "Summation with limits \\sum_{start}^{end} expression" }, {
    t("\\sum_{"),
    i(1, "n=0"),
    t("}^{"),
    i(2, "\\infty"),
    t("} "),
    i(3, "x_n"),
    i(0),
  }),
  s({ trig = "x10", dscr = "10 ^ {x}" }, {
    t("\\times 10 ^ {"),
    i(1, "x"),
    t("}"),
    i(0),
  }),
  -- psi of x
  s({ trig = "psix", dscr = "Function Psi of x \\psi(x)" }, {
    t("\\psi(x)"),
    i(0),
  }),
  s({ trig = "Psixt", dscr = "Function Psi of x \\Psi(x,t)" }, {
    t("\\Psi(x,t)"),
    i(0),
  }),

  -- Generic state kets
  s({ trig = "psi", dscr = "Generic ket |ψ⟩" }, {
    t("\\ket{\\psi}"),
    i(0),
  }),
  s({ trig = "01", dscr = "set of 0 and 1" }, {
    t("\\{0,1\\}"),
    i(0),
  }),
  s({ trig = "01n", dscr = "set of 0 and 1" }, {
    t("\\{0,1\\}^n"),
    i(0),
  }),

  -- Inner products
  s({ trig = "bk", dscr = "Inner product ⟨ψ|φ⟩" }, {
    t("\\braket{\\psi|\\phi}"),
    i(0),
  }),
  s({ trig = "prb", dscr = "Measurement Probability |⟨ψ|φ⟩|^2" }, {
    t("|\\braket{"),
    i(1, "\\psi"),
    t("|"),
    i(2, "\\phi"),
    t("}|^2"),
    i(0),
  }),
  s({ trig = "prj", dscr = "Projector |a⟩⟨b|" }, {
    t("\\ket{"),
    i(1, "a"),
    t("}\\bra{"),
    i(2, "b"),
    t("}"),
    i(0),
  }),

  -- Text eV
  s({ trig = "ev", dscr = "Electron volt \\text{eV}" }, {
    t("\\text{eV}"),
    i(0),
  }),
  -- Text eV
  s({ trig = "txt", dscr = "Text block \\text{input}" }, {
    t("\\text{"),
    i(1, "input"),
    t("}"),
    i(0),
  }),
  -- Inline math exp
  s({ trig = "in", dscr = "Inline exp $ input $" }, {
    t("$"),
    i(1, "input"),
    t("$"),
    i(0),
  }),
  -- multi line exp
  s({ trig = "mth", dscr = "Multiline exp $$ input $$" }, {
    t({ "$$", "" }),
    i(1, "input"),
    t({ "", "$$" }),
    i(0),
  }),

  s({ trig = "amth", dscr = "Multiline exp $$ input $$" }, {
    t({ "$$", "" }),
    t({ "\\begin{align*}", "" }),
    i(1, "input"),
    t({ "", "\\end{align*}" }),
    t({ "", "$$" }),
    i(0),
  }),

  s({ trig = "bmth", dscr = "Multiline exp $$ input $$" }, {
    t({ "$$", "" }),
    t({ "\\boxed{", "" }),
    i(1, "input"),
    t({ "", "}" }),
    t({ "", "$$" }),
    i(0),
  }),

  -- fractions
  s({ trig = "fr", dscr = "Fraction \\frac{}{}" }, {
    t("\\frac{"),
    i(1, "numerator"),
    t("}{"),
    i(2, "denominator"),
    t("}"),
    i(0),
  }),
  s({ trig = "grd", dscr = "dy/dx" }, {
    t("\\frac{\\partial "),
    i(1, "y"),
    t("}{\\partial "),
    i(2, "x"),
    t("}"),
    i(0),
  }),
  s({ trig = "der", dscr = "dy/dx" }, {
    t("\\frac{\\partial "),
    t("}{\\partial "),
    i(1, "x"),
    t("}("),
    i(2, "y"),
    t(")"),
    i(0),
  }),

  s({ trig = "fder", dscr = "dy/dx" }, {
    t("\\frac{\\partial "),
    i(1, "y"),
    t("}{\\partial "),
    i(2, "x"),
    t("}"),
    i(0),
  }),

  s({ trig = "dder", dscr = "dy/dx" }, {
    t("\\frac{d "),
    i(1, y),
    t("}{d "),
    i(2, "x"),
    t("}"),
    i(0),
  }),

  -- square root
  s({ trig = "sq", dscr = "Sqrt \\sqrt{input}" }, {
    t("\\sqrt{"),
    i(1, "input"),
    t("}"),
    i(0),
  }),

  -- exp
  s({ trig = "exp", dscr = "Fraction \\e^{input}" }, {
    t("e ^{"),
    i(1, "input"),
    t("}"),
    i(0),
  }),

  -- insert inpage
  s({ trig = "fig", dscr = "Markdown image with caption" }, {
    t("!["),
    t("MISSING IMAGE"),
    t("](./images/figure"),
    i(1, "n"),
    t(".png)  "),
    t({ "", "*Figure " }),
    i(2, "n"),
    t(": "),
    i(3, "--"),
    t("*"),
    i(0),
  }),

  s({ trig = "mark", dscr = "Markdown code block" }, {
    t({ "# %% [markdown]", 'r"""', "" }),
    i(1),
    t({ "", '"""', "# %%" }),
    i(0),
  }),
  s({ trig = "ln", dscr = "Natural logarithm" }, {
    t("\\ln("),
    i(1, "x"),
    t(")"),
    i(0),
  }),
  s({ trig = "log", dscr = "Logarithm with base" }, {
    t("\\log_{"),
    i(1, "b"),
    t("}("),
    i(2, "x"),
    t(")"),
    i(0),
  }),
  s({ trig = "mean", dscr = "Mean value ⟨ ⟩" }, {
    t("\\langle "),
    i(1, "input"),
    t(" \\rangle"),
    i(0),
  }),
  s({ trig = "mat2", dscr = "2x2 matrix" }, {
    t({ "\\begin{bmatrix}", "\t" }),
    i(1, "a"),
    t(" & "),
    i(2, "b"),
    t({ " \\\\", "\t" }),
    i(3, "c"),
    t(" & "),
    i(4, "d"),
    t({ "", "\\end{bmatrix}" }),
    i(0),
  }),

  s({ trig = "mat3", dscr = "3x3 matrix" }, {
    t({ "\\begin{bmatrix}", "\t" }),
    i(1, "a"),
    t(" & "),
    i(2, "b"),
    t(" & "),
    i(3, "c"),
    t({ " \\\\", "\t" }),
    i(4, "d"),
    t(" & "),
    i(5, "e"),
    t(" & "),
    i(6, "f"),
    t({ " \\\\", "\t" }),
    i(7, "g"),
    t(" & "),
    i(8, "h"),
    t(" & "),
    i(9, "i"),
    t({ "", "\\end{bmatrix}" }),
    i(0),
  }),
}
