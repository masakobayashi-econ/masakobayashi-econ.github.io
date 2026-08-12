# Masanori Kobayashi — Academic Website

Source files for Masanori Kobayashi's academic website, built with
[Quarto](https://quarto.org/).

## Requirements

- Quarto 1.9.37
- A TeX distribution with LuaLaTeX and `latexmk` (only when rebuilding the CV)
- Visual Studio Code with the LaTeX Workshop extension (optional, only when
  rebuilding the CV from the editor)

## Preview the website

From the repository root, run:

```bash
quarto preview
```

Quarto writes the rendered website to `_site/`. This directory is generated
locally and is not tracked by Git.

## Build the CV

Open `files/cv.tex` in Visual Studio Code and run the LaTeX Workshop recipe:

```text
Build CV (LuaLaTeX)
```

Alternatively, run:

```bash
./scripts/build-cv.sh files/cv.tex
```

LaTeX intermediate files and the font cache are written to `.latex-build/`.
After a successful build, the public PDF is copied to `files/cv.pdf`.

## Render the website

```bash
quarto render
```

Before publishing, verify that the following links work in the rendered site:

- CV: `files/cv.pdf`
- Research slides: `files/slides/DNBP_Masa_Kobayashi_ASET_HKU_2026.pdf`

## Publishing

The website is intended to be published at:

```text
https://masakobayashi-econ.github.io
```

GitHub Pages deployment is handled by the workflow in
`.github/workflows/publish.yml`. The repository's Pages source must be set to
**GitHub Actions**.

For this URL to be used as a GitHub user site, the repository must be named
`masakobayashi-econ.github.io` under the `masakobayashi-econ` account.
