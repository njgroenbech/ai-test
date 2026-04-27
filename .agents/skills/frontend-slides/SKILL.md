---
name: frontend-slides
description: Build a distinctive, zero-dependency HTML slide deck or convert existing presentation content into viewport-safe browser slides. Use when the user wants a talk deck, pitch deck, workshop deck, or HTML presentation polish.
---

# Frontend Slides

Create browser-native presentations that are readable, distinctive, and safe at
common viewport sizes.

## When To Use

- building a new presentation from notes or a topic
- converting an existing deck into HTML slides
- tightening layout, typography, and motion for an existing HTML deck
- exploring presentation aesthetics with a user who does not already know the
  exact style they want

## Non-Negotiables

1. Default to one self-contained HTML file with inline CSS and JavaScript.
2. Every slide must fit in a single viewport with no internal scrolling.
3. Split dense content across more slides instead of shrinking it below a
   readable size.
4. Avoid generic template aesthetics. Pick a clear visual direction.
5. Respect keyboard navigation, reduced motion, and readable contrast.

Before generating or editing a deck, read `STYLE_PRESETS.md`.

## Workflow

### 1. Detect The Mode

Choose one:

- new presentation
- conversion from pasted slide content or outline
- enhancement of an existing HTML deck

### 2. Gather Only The Needed Inputs

Ask only for the minimum missing information:

- purpose: pitch, teaching, internal review, keynote, workshop
- target length: short, medium, long
- content state: finished copy, outline, rough notes, topic only

If the user already has content, ask them to provide it before styling.

### 3. Choose A Style Direction

Prefer visual direction over abstract questionnaires.

If the user knows the direction already, use it. Otherwise:

- ask what feeling the deck should create
- propose two or three sharply different directions
- keep each direction visually specific, not generic

Use `STYLE_PRESETS.md` for the viewport-safe base, density limits, and preset
ideas.

### 4. Build The Deck

Produce:

- `presentation.html`, or
- a clearly named HTML file for the deck

Required structure:

- semantic slide sections
- shared theme variables with CSS custom properties
- a controller for keyboard, wheel, and touch navigation
- reduced-motion handling
- reveal animations that do not make the deck harder to read

### 5. Enforce Viewport Fit

Treat fit as a hard gate.

- use `height: 100vh` and `height: 100dvh` on each slide
- constrain images and cards with viewport-aware sizing
- use `clamp()` for typography and spacing
- split slides when content gets cramped

### 6. Validate

Check the deck at:

- 1920x1080
- 1280x720
- 768x1024
- 667x375
- 375x667

The deck is not done if any slide requires scrolling.

## Delivery

At handoff, report:

- file path
- chosen style direction
- slide count
- the main CSS variables or sections that control theming

## Anti-Patterns

- purple-gradient startup decks with no identity
- long bullet walls
- scrollable code or content boxes
- system-font defaults unless intentionally editorial
- decorative motion that competes with the content
