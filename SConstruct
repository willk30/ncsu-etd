import os
env = Environment(ENV=os.environ)

legacy_fn = "StudentName-dissertation"
accessible_fn = "StudentName-dissertation-accessible"
chapters = Glob("Chapter-*/Chapter-*.tex") + Glob("Appendix-*/Appendix-*.tex")
frontmatter = ["front.tex"]

legacy_pdf = env.Command(
    target=legacy_fn + ".pdf",
    source=[legacy_fn + ".tex", "StudentName-thesis.bib", "optional.tex", "ncsuthesis.cls"] + frontmatter + chapters,
    action=[
        "pdflatex " + legacy_fn,
        "bibtex " + legacy_fn,
        "pdflatex " + legacy_fn,
        "pdflatex " + legacy_fn,
    ],
)

accessible_pdf = env.Command(
    target=accessible_fn + ".pdf",
    source=[accessible_fn + ".tex", "StudentName-thesis.bib", "optional-accessible.tex", "ncsuthesis.cls"] + frontmatter + chapters,
    action=[
        "lualatex " + accessible_fn,
        "bibtex " + accessible_fn,
        "lualatex " + accessible_fn,
        "lualatex " + accessible_fn,
    ],
)

Alias("legacy", legacy_pdf)
Alias("accessible", accessible_pdf)
Default(accessible_pdf)
