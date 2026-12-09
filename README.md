# PG&J Solutions website

One-page site for PG&J Solutions (preview). GitHub Pages serves the `main` branch from `/` with Jekyll (legacy build).

Jekyll does not publish this README or anything under `_private/`. Do not add a `.nojekyll` file: that would publish `_private/` on the public site. The public pages are `index.html`, `style.css`, the icons, `og-image.png`, and `docs/capability-statement-pgj-v2.pdf`.

The capability statement source is `_private/capability-statement-source.html`. Regenerate the PDF with `_private/render-capability-statement.sh`. Owner review notes that used to sit in an HTML comment are in `_private/owner-notes.md`.
