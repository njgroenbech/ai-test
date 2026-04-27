# Tailwind Web Knowledge

Use this pack when the web frontend should default to Tailwind CSS rather than
hand-authored component CSS.

## Core Conventions

- Keep Tailwind setup explicit in source control with committed config files.
- Treat the utility system as a product velocity tool, not a license to scatter
  unreadable class strings everywhere.
- Prefer consistent spacing, typography, and surface patterns over one-off
  utility piles.
- Keep design-token extensions intentional in `tailwind.config.js`.

## React And Vite Notes

- When paired with `react-vite-frontend`, this overlay should install Tailwind
  config under `frontend/` and use Tailwind from the generated starter shell.
- Keep content globs narrow and explicit so unused utility scanning remains
  predictable.
- Extract repeated class groups into components before the UI turns into
  copy-pasted utility soup.

## Testing Focus

- build verification after style-system changes
- critical layout states across mobile and desktop
- accessibility checks after utility-heavy UI changes
- regressions in theme tokens, spacing, and responsive behavior
