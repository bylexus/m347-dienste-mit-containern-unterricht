# AGENTS.md - Development Guide for M347 Teaching Materials

## Project Overview

This repository contains teaching materials for **M347 - Dienste mit Containern** (Services with Containers), an ICT module focused on Docker and Linux containers. The project uses **reveal.js** for creating presentation slides from HTML templates with Nunjucks templating, Markdown content, and Grunt for build automation.

**Repository Structure:**
- `001_start/`, `002_linux/`, `003_netzwerk/`, etc. - Lesson-specific directories
- Each lesson contains:
  - `planung.md` - Lesson planning document
  - `unterricht.html` - Presentation slides (Nunjucks templates)
  - `moodle_material/` or `moodle_unterlagen/` - Student exercise materials
- `_base_template.html` - Base template for all presentations
- `__prepare/` - Preparatory/draft materials (excluded from builds)
- `dist/`, `plugin/`, `lib/` - reveal.js framework files
- `css/theme/` - Custom theme styling

## Build Commands

### Development Server

```bash
npm start
# or
grunt serve
```
Starts a local development server with live reload at `http://localhost:8000`. The server:
- Renders Nunjucks templates on-the-fly
- Watches for changes in `.html`, `.css`, and `.md` files
- Auto-reloads browser on file changes

### Production Build
```bash
npm run build
# or
grunt build
```
Creates a production-ready build in `m347-build/` directory:
1. Cleans previous build artifacts
2. Renders all Nunjucks templates to static HTML
3. Copies all assets (excluding node_modules, test files, `__prepare/`, etc.)

### Packaging
```bash
grunt package
```
Creates a `reveal-js-presentation.zip` archive with all presentation files.

### Clean Build Artifacts
```bash
grunt clean:build
```
Removes all `m347-build-*/` directories.

## Code Style Guidelines

### HTML/Template Files

**File Structure:**
- All presentation HTML files extend `_base_template.html`
- Use Nunjucks template syntax: `{% extends "../_base_template.html" %}`
- Override blocks: `{% block title %}`, `{% block sections %}`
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
- `{{ project.name }}` - Project name from package.json
- `{{ webroot }}` - Relative path to repository root (auto-calculated)

**Naming Conventions:**
- Presentation files: `unterricht.html` (standard name for lessons)
- Planning documents: `planung.md`
- Exercise materials: `moodle_material/` or `moodle_unterlagen/`
- Base template: `_base_template.html`
- Files starting with `_` are templates/partials

### Markdown Files

**Lesson Planning Structure (`planung.md`):**
```markdown
# Detailplan Lektion X

## Infrastruktur
- Technical requirements

## Material
- Links to resources

## Ziele
- Learning objectives

## Detailplan
| Zeit | Task |
| ---- | ---- |
| (time) | Description |
```

**Exercise Materials (`moodle_material/*/index.md`):**
- Use German language for student-facing content
- Include clear step-by-step instructions
- Reference Docker commands, file paths, and configuration examples

### File Organization

**Directory Naming:**
- Lesson directories: `00X_topic_name/` (e.g., `001_start/`, `002_linux/`)
- Preparatory materials: `__prepare/` prefix
- Build output: `m347-build/` or `m347-build-YYYY-MM-DD/`

**File Exclusions:**
Files excluded from builds and version control:
- `node_modules/`
- `m347-build*/`
- `*.zip`
- `.DS_Store`
- `Notizen.md` (personal notes)
- `__prepare/` directory

**Slide Features:**
- Markdown parsing via `data-markdown` sections
- Code highlighting with `github.min.css` theme
- Speaker notes via `plugin/notes`
- Zoom on Alt+click
- PDF export via `?print-pdf` query parameter


## Common Tasks

### Creating a New Lesson
1. Create directory: `00X_topic_name/`
2. Copy structure from existing lesson
3. Create `planung.md` with lesson plan
4. Create `unterricht.html` extending base template
5. Add `moodle_material/` subdirectory for exercises
6. Update lesson with Markdown content in `<section data-markdown>` blocks

### Updating Presentations
1. Edit `unterricht.html` in lesson directory
2. Save changes (development server auto-reloads)
3. Test in browser at `http://localhost:8000/00X_topic/unterricht.html`

### Building for Distribution
1. Run `grunt build` to generate static files
2. Output in `m347-build/` directory
3. Deploy or share build directory

This repository is for teaching Docker/container concepts to ICT students. When modifying content:
- Use **German language** for student-facing materials
- Keep technical terms in English where appropriate (e.g., "Docker", "Container")
- Include practical examples and exercises
- Reference official Docker documentation where relevant
