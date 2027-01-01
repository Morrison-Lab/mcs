# Claude Code Instructions

Project guidance for Claude Code (CLI, IDE, and the GitHub Action).
The same conventions apply to GitHub Copilot --- see [`.github/copilot-instructions.md`](.github/copilot-instructions.md), which is the source of truth for style.

## Project context

`mcs` holds the lecture notes for CSCI 201, math for computer science, as a [Quarto](https://quarto.org/) website.
It was created from the [`Morrison-Lab/qwt`](https://github.com/Morrison-Lab/qwt) template.
The general mathematics several courses share (logic and proof, sets, functions, relations, induction, growth rates) is defined here, in the chapters,
and [`Morrison-Lab/mds`](https://github.com/Morrison-Lab/mds) and the other notes link to it rather than duplicate it.
On 2026-12-08 the Functional Programming chapter moved to [`Morrison-Lab/ifp`](https://github.com/Morrison-Lab/ifp),
and the Relations, Graphs, State Machines and Finite Automata, and Trees chapters to [`Morrison-Lab/dsc`](https://github.com/Morrison-Lab/dsc).
Their pages here are redirects that keep the `#id`, and the general definitions they held (functions, domains, composition and the rest) are in `chapters/functions.qmd`,
and expressions, parse trees and algorithms in `chapters/expressions-algorithms.qmd`.
ifp and dsc have mcs as a submodule, but only to resolve links to ids defined here.
They include no `_subfiles/` file from it.
A subfile that no page here includes belongs on the site that shows it, not here.
Assessments, solutions and labs belong in the private `Morrison-Lab/mcsg` repository, never here.
The CSCI 201 syllabus, calendar and Canvas sync belong in `Morrison-Lab/csci201`, the course-logistics shell ([mcs#94](https://github.com/Morrison-Lab/mcs/issues/94)).
The navbar and sidebar link that site's syllabus, calendar, and prerequisite self-test directly.
`chapters/syllabus.qmd`, `chapters/calendar.qmd`, and `chapters/prerequisite-self-test.qmd` stay only to forward old links there, through `chapters/_forward-to-csci201.qmd`.
Edit the originals in csci201.

Authoritative style guides:

- [UCD-SERG Lab Manual](https://ucd-serg.github.io/lab-manual/) (source: <https://github.com/UCD-SERG/lab-manual>)
- [*Principles of Scientific Writing*](https://morrison-lab.github.io/psw/) (source: <https://github.com/Morrison-Lab/psw>), for prose

## Repository layout

- `index.qmd`, `chapters/`, `appendix-*.qmd` --- Quarto source pages
- `references.qmd` --- standalone reference page; excluded from the default website
  render (`!references.qmd` in `_quarto-website.yml`), so it isn't part of the
  normal site build
- `_quarto.yml`, `_quarto-website.yml` --- Quarto project + website config
- `_extensions/` --- vendored Quarto extensions (including `code-language-labels`, which labels each code block with its language in every output format;
  vendored from [`d-morrison/code-language-labels`](https://github.com/d-morrison/code-language-labels)),
  and `Morrison-Lab/rainbow-parens`, which colors matching brackets by nesting depth in HTML math and code
  (from [`Morrison-Lab/rainbow-parens`](https://github.com/Morrison-Lab/rainbow-parens);
  update it with `quarto add Morrison-Lab/rainbow-parens`, not by hand),
  and `Morrison-Lab/racket-doc-links`, which links Racket names to their definitions in the [Racket documentation](https://docs.racket-lang.org/), as `code-link` does for R:
  names in inline code in every format, and names in racket code blocks in HTML and revealjs only;
  a name the page binds with one of the forms listed in the extension's README is not linked (it expands no macros)
  (from [`Morrison-Lab/racket-doc-links`](https://github.com/Morrison-Lab/racket-doc-links);
  update it with `quarto add Morrison-Lab/racket-doc-links`, not by hand).
  Since v0.2.0 it also links Python library names in python code blocks to the [Python documentation](https://docs.python.org/3/) the same way
- `tools/install-extensions.py`, `tools/install_extensions/` --- `pre-render` step that fetches `coatless-quarto/custom-callout` at a pinned commit, which is [under the AGPL 3.0 (csci201#32)](https://github.com/Morrison-Lab/csci201/issues/32), so it is not vendored.
  Vendored from [`Morrison-Lab/qwt`](https://github.com/Morrison-Lab/qwt) by `.github/workflows/sync-site-scaffolding.yml` (do not edit them here; edit them in qwt).
  The filters list the extension by path, because Quarto resolves an extension by name before the `pre-render` step runs
- `latex-macros/` --- git submodule for shortcode/macro definitions (see `.gitmodules`)
- `lean/` --- a Lake project of Verbose Lean 4 proofs that CI compiles (`.github/workflows/check-lean.yml`).
  It is a check beside the prose proofs, and no page shows it.
  Pin updates: run `lake update` in `lean/` and commit `lake-manifest.json`
- `chapters/<topic>.qmd` --- one page per topic, a spine of headings, slide breaks, and includes.
  The sidebar sections group the pages into chapters of these notes (called modules until [mcs#598](https://github.com/Morrison-Lab/mcs/issues/598), as in ifp and dsc),
  and each wedge of the Dependency Tree is one of these chapters.
  Call a file under `chapters/` a page in reader-facing text and in reviews.
  The folder keeps its name, because page addresses are an interface.
  Each page's units live in `chapters/_subfiles/<topic>/`, one div per file named `_<stem>_<type>.qmd`
  (`chapters/functions.qmd` and `chapters/expressions-algorithms.qmd` are the exceptions:
  they have no units of their own and include only shared `_subfiles/` files;
  `functional-programming`, `relations`, `graphs`, `automata` and `trees` are redirects to fp and dsc)
- `_subfiles/<topic>/` --- the shared basics moved here from `mds` (Morrison-Lab/mcs#60):
  logic and proof writing, sets, functions, induction, growth rates and the rest.
  The relation-property subfiles moved on to dsc, the only site that showed them.
  The pages under `chapters/` include them (Morrison-Lab/mcs#246).
  The old top-level reference pages (`sets.qmd`, `functions.qmd`, and the rest) are now stubs that point to the pages under `chapters/`;
  keep them, since other sites link to their URLs and `anchor-landing.html` forwards those links by id
  They are named `_<stem>_<type>.qmd`, like the subfiles under `chapters/_subfiles/` (`_big-o_def.qmd`).
  They began as verbatim copies of the `mds` files, which are named `_<type>-<stem>.qmd`;
  the rename changed no content, so every `#id` survives
- `_extensions/Morrison-Lab/qwx/` --- the lab's shared filters, from [`Morrison-Lab/qwx`](https://github.com/Morrison-Lab/qwx) (do not edit them here;
  fix them in qwx, and the weekly file sync (`.github/workflows/sync-site-scaffolding.yml`) brings the change here:
  each gha list it names also updates the lab extensions that this site has;
  the same files serve mcs, ifp, dsc, and csci201).
  `watch-callouts.lua` folds and anchors each Watch (`.videos`) and Read (`.reading`) callout.
  The site lists it by path, before custom-callout.
  It was a copy of lds's filter in `filters/` until [qwx#12](https://github.com/Morrison-Lab/qwx/issues/12).
  `cross-page-refs.lua` turns a cross-reference to a div on another page (`@def-predicate`, cited by an mds definition) into a link to that page;
  Quarto resolves `@id` only within a page, so without it the reference renders as "?@def-predicate".
  It also repoints the links mds text carries (`[text](#def-foo)`, `[text](number-systems.qmd#def-foo)`) at the page here that defines the id,
  and leaves an id no page here defines alone (`cross-page-refs: fallbacks: []` in `_quarto.yml`).
  mcs has no notes submodule since mcs#133.
  To cite another lab site's id, write `@mds:def-foo` or `[text](@mds:def-foo)`, which `cross-site-xrefs.lua` links from that site's published `anchor-index.json`.
  `a11y.lua`, with `a11y.css` and `a11y.js`, fixes [the accessibility problems the WCAG 2.1 AA audit found](https://github.com/Morrison-Lab/csci201/issues/203).
  Since 0.11.2 the extension also runs `math-xrefs.lua` (numbered, linked citations inside formulas), `fit-equations.lua` (keeps wide derivations on the page), `apostrophes.lua`, `collapse-all.lua` (a button that folds or opens every box), and `zoom-equations.lua` (a larger view of a selected display equation).
  Version 0.12.0 adds `handout-numbers.lua` (PDF theorem numbers match the web page), and 0.14.0 adds `slide-room.lua` (room below a scrolling slide).
  [The old `.equation-anchor` rules block the larger view](https://github.com/Morrison-Lab/qwx/issues/33), so `styles.css` must not bring them back.
  `label-first.lua`, listed by path for PDF only, runs after Quarto's own filters: it moves the `\label` of each remark and solution from the end of its environment to just after its title,
  because a callout box split at the foot of a page can drop a trailing label, and the handout then prints "Remark ??"
  `breakable-code-figures.lua`, listed the same way, lets a figure that shows its code continue on the next page instead of running off the foot of this one
- `div-edit-links.lua`, `div-edit-links.html` --- vendored from qwt by `.github/workflows/sync-site-scaffolding.yml` (do not edit them here).
  HTML only: the filter, listed at `pre-ast`, gives each div living in its own subfile (`_*.qmd`) a pencil link that opens that subfile in GitHub's editor
  ([qwt#254](https://github.com/Morrison-Lab/qwt/issues/254)).
  It maps each id to the subfile whose first div fence holds it, so it relies on one div per subfile,
  and the script builds each URL from the page's "Edit this page" link.
  An id two subfiles define, or a subfile in a submodule, gets no link, and `div-edit-links: false` turns a page's links off
- `fit-slide-math.html` --- revealjs include (`include-after-body`), vendored from qwt by `.github/workflows/sync-site-scaffolding.yml` (do not edit it here),
  that shrinks a displayed formula wider than its slide,
  because [a slide cuts off whatever runs past its right edge](https://github.com/Morrison-Lab/qwt/issues/273)
- `topic-neighborhoods.lua` --- filter, vendored from qwt by `.github/workflows/sync-site-scaffolding.yml` (do not edit it here),
  that puts two diagrams on each page that the CSCI 201 topic map names:
  one at the top, of the earlier topics that the page's topics build on,
  and one at the end, of the later topics that build on them;
  it fetches the diagrams from csci201's `topic-neighborhoods.json` (the `topic-neighborhoods: url:` in `_quarto.yml`), which csci201's `tools/course_connections.py` writes from its `data/course-connections.yml`.
  To change a page's diagram, change that YAML in csci201
- `tools/build_dependency_graph.py`, `dependency-graph.js`, `dependency-tree.qmd` --- the prerequisite graph of the definitions and results in the chapters.
  A `pre-render` step writes `dependency-graph.json` (git-ignored), and only `dependency-tree.qmd` loads the script.
  The builder and script are vendored copies of gha's [`build-dependency-graph`](https://github.com/Morrison-Lab/gha/tree/main/build-dependency-graph) action, which lds, mds, pds and sds vendor too:
  change them in gha, and `.github/workflows/sync-site-scaffolding.yml` copies them here, since a local `pre-render` step needs a copy
  (ending the copies is [gha#1797](https://github.com/Morrison-Lab/gha/issues/1797)).
  The JSON's `pages` key tells the script where the pages sit relative to the JSON, since `dependency-tree.qmd` is at the root and the pages are in `chapters/`.
  Without it, every node link on the tree pointed at a missing page, as [mcs#390](https://github.com/Morrison-Lab/mcs/issues/390) reports.
  The preview workflow runs gha's `check_dependency_links.py` on the rendered site, read from gha's `v3` tag rather than copied here, and fails on a node link whose page or anchor the render lacks
- `tools/racket-engine.R`, `tools/racket-pieces.R`, `tools/racket-eval.rkt`, `chapters/_subfiles/_racket-setup.qmd` --- [the knitr engine that runs `{racket}` chunks](https://github.com/Morrison-Lab/mcs/issues/131).
  knitr and Quarto have no Racket engine, so a page with racket chunks includes `_racket-setup.qmd` once, after the macros include, to register it.
  [Vendored from `Morrison-Lab/qwt`](https://github.com/Morrison-Lab/qwt/issues/257) by `.github/workflows/sync-site-scaffolding.yml`;
  do not edit them here, edit them in qwt.
  Each chunk runs in a fresh `racket` process that first replays the page's earlier racket chunks silently,
  so a chunk can use what an earlier one defined;
  the page then shows the value of each top-level form as the Racket REPL prints it, prefixed with `;`.
  A chunk that raises an error stops the render unless it sets `#| error: true`;
  `.lintr.R` registers the engine name too, because lintr lints a chunk with an engine knitr does not know as R
- `_extensions/Morrison-Lab/course-notes/` --- HTML only: adds a "WWU courses" note to the end of a page under `chapters/`,
  listing the courses whose topics link to the page's topics
  (from [`Morrison-Lab/course-notes`](https://github.com/Morrison-Lab/course-notes), which ifp and dsc vendor too;
  update it with `quarto add Morrison-Lab/course-notes`, not by hand).
  It reads `data/course-connections.yml` from the default branch of `Morrison-Lab/csci201` at render time (cached for an hour in `.quarto/course-notes/`) and matches a page by the topics' `url` against `course-notes: site-url:` in `_quarto.yml`, so no page carries a course list;
  edit the data there, not the pages
- `R/`, `man/`, `DESCRIPTION`, `NAMESPACE` --- the project is also a small R package
- `references.bib` --- BibTeX bibliography
- `data/sources.csv` --- the record of the openly licensed materials surveyed for the notes, one row per work with its license and the pages it covers
  (ai-config's `shared/workflow/survey-open-materials.md`).
  `.github/workflows/check-sources-record.yml` calls gha's `check-sources-record`, which fails a PR that adds a page no row covers
- `offwhite.scss`, `theme-picker.html` --- the website's Light / Off-white / Parchment / Dark theme dropdown (`theme-picker.html` builds it, `offwhite.scss` styles the two tinted palettes);
  the choice is saved under `lds-theme` (reading the older `mln-theme` as a fallback), shared with the slides and with the other sites on this origin
- `page-navigation.html` --- HTML include (`format.html.include-after-body`) that adds floating previous/next arrows in the page margins and fixes navbar highlighting now that Home is in the sidebar;
  vendored from `Morrison-Lab/lbt` (a private repo, so not linked)
- `anchor-landing.html` --- HTML include (`format.html.include-after-body`) that keeps the reader's place while equations and images change the page height
  (vendored from `Morrison-Lab/qwt` by `.github/workflows/sync-site-scaffolding.yml`; do not edit it here).
  It also sends a link to an id that moved to another page on to that page, using `_site/anchor-index.json`
- `anchor-index.py` --- `post-render` step, vendored from qwt the same way, that writes `_site/anchor-index.json`, which page holds each id
- `styles.css` --- website styling;
  `styles-reveal.scss`, `qwt-reveal-toggle.html` (the same four-theme dropdown for slides), and the `revealjs-*.lua` filters drive the reveal.js slide output
- `images/` --- figures for the pages (create it with the first figure)
- `.github/workflows/` --- CI workflow definitions
- `.github/scripts/` --- helper scripts used by workflows
- `.github/instructions/` --- path-scoped Copilot rules that attach by file glob (see `.github/copilot-instructions.md`)
- `CONTRIBUTING.md` --- contributor guide
- `_site/`, `_freeze/`, `.quarto/` --- build artifacts (do not edit by hand)

## Style conventions

Mirrors [`.github/copilot-instructions.md`](.github/copilot-instructions.md).
Key points:

- **Lists of 3+ items**: use bullet lists rather than comma-separated prose.
  Always leave a blank line before a markdown bullet list (especially in `.qmd` files).
- **Code chunks**: HTML output folds code by default: `_quarto-website.yml` sets `code-fold: true` (with `code-tools: true`, so readers can show all code at once), as rme does.
  Keep the default when the *output* (plot, table) is the point and the code is incidental.
  Set `#| code-fold: false` on tutorial code, short examples, code that is the main focus, and chunks where the console output is the main content.
- **R style**: respect `.lintr.R`.
  Run `lintr::lint_dir()` before declaring R changes done.
- **Navigation**: `_quarto-website.yml` defines a docked sidebar because `page-navigation: true` builds its previous/next links from the sidebar.
  Add each new page to both the navbar and the sidebar, in the same order.
  Keep Home as the first sidebar entry and keep `page-navigation.html` included, which fixes the navbar highlighting that entry would otherwise break (see the comments in `_quarto-website.yml` and `page-navigation.html`).
- **Quarto chunks**: prefer chunk options as YAML-style `#|` directives, not as inline `r, opt = val` arguments.

## Working in this repo

- **Don't edit generated files**: `_site/` and `_freeze/` are build outputs.
  `README.md` is written by hand (there is no `README.Rmd`).
- **Local preview**: `quarto preview` (live reload).
  Full build: `quarto render`.
  When verifying a single edited page, render just that page (`quarto render <file>.qmd --to html`) rather than the whole site --- the `/render` command is for the full build.
- **Racket**: rendering a page with `{racket}` chunks needs `racket` on `PATH`
  (Debian/Ubuntu: `apt-get install racket`; the preview, publish and Copilot setup workflows install it).
  Write Racket code that a page shows as a `{racket}` chunk, not a plain `racket` fence,
  and show what it returns through the chunk's output rather than typing the value in the prose.
  A syntax template such as `(define (f x1 ... xn) body)` is not runnable and stays a plain fence.
- **Submodule**: `latex-macros/` is the only git submodule (see `.gitmodules`).
  Run `git submodule update --init --recursive` after cloning.
- **Spell check**: words go in `inst/WORDLIST` (see `.github/workflows/check-spelling.yaml`).
  Update the wordlist instead of disabling the check.
  That check reads only `DESCRIPTION`, `man/`, `vignettes/`, and the Markdown files at the root.
  `check-typos.yml` covers the pages: it flags known misspellings on the lines a pull request adds.
  A word that it misreads goes in `_typos.toml`.
- **Link check**: tuned in `lychee.toml`; prefer fixing broken links over adding exceptions.
- **Other CI checks**: workflows also verify bibliography DOIs (`check-bibliography-dois.yml`) and flag non-standard characters (`check-non-standard-chars.yaml`).
  Fix the flagged source rather than relaxing the check.
- **Annotation gate**: `annotation-gate.yml` fails a PR on any CI annotation, warnings included,
  so a warn-only gha check (`check-exm-figures`, `check-results-in-remarks`, `check-avoided-words`) still blocks a PR on lines it touches.
  An example with nothing to plot takes `<!-- no-figure: reason -->` inside its div (mcs#216).
- **Cross-references**: `check-unresolvable-refs.yml` flags an `@id` inside math, which prints literally,
  and an `@sec-` reference, which the PDF handout prints as "Section" with no number because it does not number sections.
  Cite outside the math, and link a section as `[text](#sec-id)`.
- **Running the CI checks locally** (mcs#214): before each push, run every gha check this repository's workflows call, with their own settings, in one command (about 10 seconds):

  ```bash
  python3 ../gha/content-checks/run-caller-checks.py
  ```

  It needs a clone of [Morrison-Lab/gha](https://github.com/Morrison-Lab/gha) beside this one (pull it first),
  and the submodule checked out (`git submodule update --init latex-macros`).
  It checks the merge of `origin/main` and your branch, uncommitted changes included.
  Stage new files first, because it skips untracked files.
  At the end it lists the checks that run only in CI, such as `check-links`.
  - **Do:** run it before the first push, and label every new display equation, which `check-equation-labels` requires.
  - **Don't:** run a check's own script by hand without its `*_BASE_REF` variable: depending on the check, it then skips (`check-multipart-exercises`) or reports findings the PR never touched.
- **Dependencies**: Dependabot auto-updates the `latex-macros` submodule and GitHub Actions (see `.github/dependabot.yml`);
  don't bump those by hand unless a PR needs it.

## ai-config plugin

`.claude/settings.json` declares the `Morrison-Lab` marketplace (source:
[`Morrison-Lab/ai-config`](https://github.com/Morrison-Lab/ai-config)) and enables
its `ai-config@Morrison-Lab` plugin, along with the `posit-dev-skills` and `sembr`
marketplaces the qwt template also carries, matching
[`Morrison-Lab/qbt`](https://github.com/Morrison-Lab/qbt).
Declaring is not
installing: a local session still needs `claude plugin install ai-config@Morrison-Lab`
once.
This declaration came from the qwt template.

## Pull request expectations

- Keep PRs scoped --- bug fixes shouldn't smuggle in refactors.
- Write commit messages and PR descriptions explaining the *why*, not just the *what*.
- A PR that edits a published page says whether it corrects an error readers may have seen, which `check-errata-label.yml` checks.
  A correction takes the `errata` label and one line in the PR description for each page,
  `Errata: [Page title](https://morrison-lab.github.io/mcs/chapters/<page>.html): what changed.`,
  from which csci201 builds its [Corrections page](https://morrison-lab.github.io/csci201/chapters/errata.html).
  Start each line with `Errata:`, with no bullet or bold.
  The check accepts a bulleted or bold line, but csci201's weekly update does not read one.
  When a labeled PR has only such lines, [the update stops for all four sites (gha#2860)](https://github.com/Morrison-Lab/gha/issues/2860).
  When it also has a plain line, the update leaves the others out without a message.
  The home page's address is `https://morrison-lab.github.io/mcs/index.html`.
  Any other edit takes `Errata: none: <reason>`.
- Don't bypass CI failures (spell check, link check, lint, bibliography DOIs, non-standard chars) --- fix the underlying issue.
- Don't commit `_site/` or `_freeze/` changes unless that is genuinely the intent of the PR.

## Things to avoid

- Adding new top-level dependencies (R packages, Quarto extensions) without a clear reason;
  each dependency is one more thing to keep updated.
- Reformatting unrelated files.
- Inventing URLs or citations --- only use sources actually present in `references.bib` or explicitly provided.

<!-- ai-config:begin (managed by Morrison-Lab/ai-config scripts/wire-repo-config.py) -->
## Cross-project agent rules (ai-config)

This repository follows the maintainer's cross-project agent rules in
[Morrison-Lab/ai-config](https://github.com/Morrison-Lab/ai-config).
If your harness has not already loaded them (Claude Code loads them through
the ai-config plugin), read
[AGENTS.md](https://github.com/Morrison-Lab/ai-config/blob/main/AGENTS.md)
before starting work, and follow it alongside this file.
This file's own instructions add to those rules, and win only where they are
more specific.
<!-- ai-config:end -->
