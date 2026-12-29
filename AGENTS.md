# AGENTS.md - Development Guide for M347 Teaching Materials

## Project Overview

This repository (`002_Unterrichtsplanung/`) contains the teaching materials for **M347 - Dienste mit Containern** (Services with Containers), an ICT module about Docker and Linux containers. Presentation slides use **reveal.js**, with HTML templates in **Nunjucks** and Markdown content. **Grunt** does the build automation.

All paths in this file are relative to this directory (the repository root).

**Repository Structure:**

- `index.html` - **Jahresplan** (semester plan) with a link to each lesson. It extends `_base_template.html` (no `../`, because it is in the root).
- `001_start/` … `017_bonus1/` - Lesson directories. Typical content:
  - `planung.md` - Lesson planning document
  - `unterricht.html` - Presentation slides (Nunjucks template)
  - `moodle_material/` or `moodle_unterlagen/` - Student exercise materials
  - Not all lessons have all files. Examples: `012_lb1/` (exam preparation, no slides), `013_testing_qs/` (only `planung.md`), `014_projektarbeit/` (see below).
- `014_projektarbeit/` - Project work (LBV 50%): assignment in `moodle_material/`, grading template, grading prompt, student submissions in `Abgaben/`, planning notes. **For the teacher only: excluded from the build.**
- `_base_template.html` - Base template for all presentations
- `__prepare/` - Preparatory/draft materials (excluded from the build)
- `Notizen.md` - Personal notes of the teacher (excluded from the build)
- `dist/`, `plugin/`, `lib/`, `js/` - reveal.js framework files
- `css/theme/` - Custom theme styling
- `data/` - Shared assets (e.g. logo in the header)

The parent directory (outside of this repository) contains other material of the module, e.g. the module description and competence matrix (`../004_Unterrichts-Unterlagen/`) and code examples (`../code_projekt_*`).

## Requirements

- Node.js 18 (see `.nvmrc`)
- `npm install` installs Grunt and the other dependencies

## Build Commands

### Development Server

```bash
npm start
# or
npx grunt serve
```

Starts a local development server with live reload at `http://localhost:8000` (or the next free port). The server:

- Renders Nunjucks templates on-the-fly
- Watches for changes in `.html`, `.css`, and `.md` files
- Auto-reloads the browser on file changes

### Production Build

```bash
npm run build
# or
npx grunt build
```

Creates a static build in the `m347-build/` directory:

1. Deletes `m347-build/` (and old `m347-build-*/` directories)
2. Renders all Nunjucks templates to static HTML
3. Copies all other files. Excluded: `node_modules/`, `test/`, `m347-build*/`, `m347-build.zip`, `__prepare/`, `014_projektarbeit/`, `Notizen.md`, `AGENTS.md`, `CLAUDE.md`, `README.md`, `Gruntfile.js`, `package*.json`, `*.scss`, `css/theme/source/`, dotfiles

The HTML rendering also excludes `__prepare/`, `014_projektarbeit/`, `plugin/`, `test/`, `node_modules/`, `demo.html`, and files that start with `_`.

### Packaging

```bash
npx grunt package
```

Runs `build`, then packs the content of `m347-build/` into `m347-build.zip`.

### Clean Build Artifacts

```bash
npx grunt clean:build
```

Deletes `m347-build/` and old `m347-build-*/` directories.

### Not usable

- The task `pdf` in `Gruntfile.js` has no configuration, and `puppeteer` is not installed. To make a PDF, use the `?print-pdf` query parameter in the browser (see below).

## Code Style Guidelines

### HTML/Template Files

**File Structure:**

- All presentation HTML files extend `_base_template.html`
- The Nunjucks root is the repository root. Lessons use `{% extends "../_base_template.html" %}`, `index.html` uses `{% extends "_base_template.html" %}`.
- Blocks in the base template:
  - `{% block title %}` - Browser title (default: project name)
  - `{% block modulname %}` - Text in the slide header (default: project name)
  - `{% block sections %}` - The slides
- Slides use reveal.js sections with Markdown:

```html
{% extends "../_base_template.html" %}
{% block title %}Lektion X - Title{% endblock %}

{% block sections %}
<section data-markdown>
  <textarea data-template>
# Slide Title
Content here...
  </textarea>
</section>
{% endblock %}
```

**Nunjucks Variables:**

- `{{ project.name }}` - Project name from `package.json` (`project.name`)
- `{{ webroot }}` - Relative path to the repository root (auto-calculated)

**Naming Conventions:**

- Presentation files: `unterricht.html` (standard name for lessons)
- Planning documents: `planung.md`
- Exercise materials: `moodle_material/` (older lessons: `moodle_unterlagen/`)
- Base template: `_base_template.html`
- Files that start with `_` are templates/partials (not rendered in the build)

### Markdown Files

**Lesson Planning Structure (`planung.md`):**

The existing files do not all use the same structure. Use this structure for new files (as in the newer lessons):

```markdown
# Lektion X - Title

## Ziele
- Learning objectives

## Detailplan
| Dauer | Task | Sozialform |
| ----- | ---- | ---------- |
| (time) | Description | (e.g. Plenum, Einzelarbeit) |
```

Optional sections: `## Infrastruktur`, `## Material`, `## Themen`, `## Unterrichts-Ablauf`.

**Exercise Materials (`moodle_material/*/index.md`):**

- Use German language for student-facing content
- Include clear step-by-step instructions
- Reference Docker commands, file paths, and configuration examples

### File Organization

**Directory Naming:**

- Lesson directories: `NNN_topic_name/` with 3 digits (e.g. `001_start/`, `014_projektarbeit/`)
- Preparatory materials: `__prepare/`
- Build output: `m347-build/`, package: `m347-build.zip`

**Ignored by Git (`.gitignore`):**

- `node_modules/`, `m347-build*/`, `*.zip`, `.DS_Store`, `data/`
- Note: `data/logo-kanton-thurgau.svg` was added before the ignore rule and is still tracked. New files in `data/` are not tracked.
- `Notizen.md` and `__prepare/` are **tracked** by Git. They are only excluded from the build.

**Slide Features:**

- Markdown parsing via `data-markdown` sections
- Code highlighting with the `github.min.css` theme
- Speaker notes via `plugin/notes`
- Zoom on Alt+click
- PDF export via the `?print-pdf` query parameter

## Common Tasks

### Creating a New Lesson

1. Create directory: `NNN_topic_name/`
2. Copy the structure from an existing lesson
3. Create `planung.md` with the lesson plan
4. Create `unterricht.html` that extends the base template
5. Add a `moodle_material/` subdirectory for exercises
6. Add Markdown content in `<section data-markdown>` blocks
7. Add the lesson to the Jahresplan in `index.html`

### Updating Presentations

1. Edit `unterricht.html` in the lesson directory
2. Save changes (the development server auto-reloads)
3. Test in the browser at `http://localhost:8000/NNN_topic/unterricht.html`

### Building for Distribution

1. Run `npx grunt package` (or `npm run build` without zip)
2. Output: `m347-build/` and `m347-build.zip`
3. Deploy or share the build directory or zip

This repository is for teaching Docker/container concepts to ICT apprentices (1st year). When you change content:

- Use **German language** for student-facing materials (Swiss spelling: "ss" instead of "ß")
- Keep technical terms in English where appropriate (e.g. "Docker", "Container")
- Include practical examples and exercises
- Reference official Docker documentation where relevant
