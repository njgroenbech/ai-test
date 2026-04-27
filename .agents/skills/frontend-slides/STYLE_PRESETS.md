# Frontend Slides Style Reference

Use this file as the common base for viewport-safe HTML presentations.

## Hard Rule

One slide equals one viewport.

If the content does not fit comfortably, split it into another slide.

## Density Limits

| Slide type | Maximum density |
| --- | --- |
| Title | 1 heading, 1 subtitle, optional tagline |
| Content | 1 heading and 4-6 bullets, or 2 short paragraphs |
| Grid | up to 6 compact cards |
| Quote | 1 quote plus attribution |
| Code | roughly 8-10 lines |
| Image | 1 primary image constrained by viewport height |

## Mandatory Base CSS

```css
html,
body {
  height: 100%;
  overflow-x: hidden;
}

html {
  scroll-snap-type: y mandatory;
  scroll-behavior: smooth;
}

:root {
  --slide-padding: clamp(1rem, 4vw, 4rem);
  --content-gap: clamp(0.5rem, 2vw, 2rem);
  --title-size: clamp(1.5rem, 5vw, 4rem);
  --h2-size: clamp(1.25rem, 3.5vw, 2.5rem);
  --body-size: clamp(0.8rem, 1.5vw, 1.125rem);
  --small-size: clamp(0.65rem, 1vw, 0.875rem);
}

.slide {
  width: 100vw;
  height: 100vh;
  height: 100dvh;
  overflow: hidden;
  scroll-snap-align: start;
  display: flex;
  flex-direction: column;
  position: relative;
}

.slide-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  justify-content: center;
  max-height: 100%;
  overflow: hidden;
  padding: var(--slide-padding);
  gap: var(--content-gap);
}

.grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(min(100%, 240px), 1fr));
  gap: clamp(0.5rem, 1.5vw, 1rem);
}

img,
.image-frame {
  max-width: 100%;
  max-height: min(50vh, 420px);
  object-fit: contain;
}

@media (max-height: 700px) {
  :root {
    --slide-padding: clamp(0.75rem, 3vw, 2rem);
    --title-size: clamp(1.25rem, 4.5vw, 2.75rem);
    --h2-size: clamp(1rem, 3vw, 1.9rem);
  }
}

@media (max-height: 600px) {
  :root {
    --slide-padding: clamp(0.5rem, 2.5vw, 1.5rem);
    --body-size: clamp(0.72rem, 1.2vw, 0.95rem);
  }
}

@media (max-width: 600px) {
  :root {
    --title-size: clamp(1.25rem, 7vw, 2.5rem);
  }

  .grid {
    grid-template-columns: 1fr;
  }
}

@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.2s !important;
  }

  html {
    scroll-behavior: auto;
  }
}
```

## Preset Directions

### Bold Signal

- high-contrast keynote look
- heavy display type plus clean body copy
- sharp geometry and oversized section markers

### Electric Studio

- editorial split layouts
- monochrome base with one saturated accent
- clean alignment and restrained motion

### Dark Botanical

- atmospheric dark backgrounds
- serif plus sans pairing
- blurred abstract shapes and subtle metallic accents

### Notebook Tabs

- structured report or workshop feel
- paper-like surfaces and tabbed navigation cues
- strong hierarchy without feeling corporate-generic

## Validation Checklist

- every slide uses viewport-locked height and hidden overflow
- typography and spacing scale with `clamp()`
- short-height breakpoints keep slides readable
- images stay within viewport-safe bounds
- if any slide feels cramped, split it
