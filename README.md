# Waar staat Nederland? – landing page

Static two-page website, generated from R Markdown and hosted on GitHub Pages.

| Source (edit these)       | Output (published)          | Content                                   |
|---------------------------|-----------------------------|-------------------------------------------|
| `index.Rmd`               | `index.html`                | Landing page (hero + three info sections) |
| `gegevensbescherming.Rmd` | `gegevensbescherming.html`  | Privacy statement, linked from "deze pagina" |

```
.
├── index.Rmd                  # page 1
├── gegevensbescherming.Rmd    # page 2
├── build.R                    # knits both pages
├── assets/
│   ├── template.html          # minimal HTML template (replaces R Markdown's Bootstrap layout)
│   ├── style.css              # all layout, fonts and colours
│   ├── fonts/                 # self-hosted Wix Madefor Display (SIL OFL 1.1, see OFL.txt)
│   └── img/                   # logo + background image
├── .nojekyll                  # tells GitHub Pages to serve files as-is
└── .gitignore
```

## Build

Requirements: R (≥ 4.1) with the `rmarkdown` and `knitr` packages, and pandoc
(bundled with RStudio).

- **RStudio:** open the project folder and run `source("build.R")`.
  (Pressing *Knit* on a single `.Rmd` also works.)
- **Command line:**

  ```
  Rscript build.R
  ```

  Outside RStudio, pandoc must be on the `PATH`, or point R to RStudio's copy, e.g. in PowerShell:
  `$env:RSTUDIO_PANDOC = "C:\Program Files\RStudio\resources\app\bin\quarto\bin\tools"`.

Always commit the regenerated `.html` files together with the `.Rmd` changes:
GitHub Pages serves the HTML, it does not knit.

## Images

- **Background image (page 1):** `assets/img/hero.jpg` (2000 × 1335 px). To swap it, put the new
  file in `assets/img/` and change the path in the `setup` chunk of `index.Rmd`
  (`hero_image <- "assets/img/hero.jpg"`). In `assets/style.css`:
  - `--hero-position` picks which part of the photo stays visible when it is cropped;
  - `--hero-overlay` is the light white wash over the photo (`transparent` removes it);
  - on phones the whole photo is shown above the text; if the new image has a different
    shape, change `66.75vw` (= height / width × 100) in the phone section.
- **Logos (both pages):** `assets/img/tilburg-university-logo.svg` (`logo:`) and, next to it,
  the Cronos logo `assets/img/logo-2.png` (`logo2:`, screen-reader text in `logo2-alt:`), set in the
  YAML header of both `.Rmd` files. `logo-2.png` is the supplied 1000 × 1000 JPG with the white
  margin trimmed off and scaled to 168 px high (via `magick::image_trim()` / `image_scale()`).

Then rebuild.

## Still to fill in

- `[telefoonnummer]` and `[e-mailadres]` in the "Hulp nodig?" section of `index.Rmd`
  (kept verbatim from the source text until the details are known).
## Publish on GitHub Pages

1. Create a new repository on GitHub (it can be public or, with a paid plan, private).
2. Push this folder to it:

   ```
   git init
   git add .
   git commit -m "Landing page Waar staat Nederland?"
   git branch -M main
   git remote add origin https://github.com/<user>/<repo>.git
   git push -u origin main
   ```

3. On GitHub: **Settings → Pages → Build and deployment → Source: Deploy from a branch**,
   branch `main`, folder `/ (root)` → **Save**.
4. After a minute the site is live at `https://<user>.github.io/<repo>/`.
   This is the link to put in the e-mail invitation. The privacy page is at
   `https://<user>.github.io/<repo>/gegevensbescherming.html`.

## Text

All wording is taken verbatim from *Cronos website tekst v1.docx*. The only deviation, agreed
on 2 Dec 2026: the sentences referring to the removed "Start vragenlijst" button
("Om te beginnen met de vragenlijst, klik hieronder op de knop 'Start vragenlijst'. Daardoor wordt u
doorgestuurd naar de inlogpagina, waar u uw toegangscode uit de brief kunt invullen.")
were removed, since the questionnaire link is in the e-mail invitation.
