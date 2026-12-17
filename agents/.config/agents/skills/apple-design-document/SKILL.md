---
name: apple-design-document
description: Create clean Apple-inspired HTML documents, interactive diagrams, architecture explainers, dashboards, and visual presentations with light and dark mode. Use by default for standalone HTML visualizations and when Hans asks for Apple-style design or the style of the Hatchet chat diagram. Respect an existing product design system unless asked to restyle it.
---

# Apple-inspired visual documents

Make the subject easy to understand at a glance. Use the restraint of an Apple product page, not a mock macOS window. Never add Apple branding.

## Start from the content

- Identify the one question the visual must answer. Lead with the answer in a short headline and one or two sentences. Put the main visual directly below it, visible on a laptop without a long scroll.
- Choose the visual that fits: a flow for architecture, aligned rows for comparisons, a timeline for rollout, a chart with units for measurements. Don't make everything a grid of cards.
- Clearly separate existing behavior, proposed behavior, assumptions and measured results. Never invent numbers for visual polish. Label illustrative calculations.
- Use the user's vocabulary. Prefer concrete verbs and short labels. Move secondary explanations into details or captions, never essential conclusions.

## Build

For standalone work, read `assets/starter.html` relative to this skill. Copy it to the destination and adapt it, or reuse just its tokens and theme logic. Replace all example copy, including the title, storage key if appropriate, and accessibility labels. Deliver one offline HTML file with inline CSS, JS and SVG. Default to `~/Downloads/<descriptive-name>.html` on Hans's Mac unless a destination is specified. Do not modify the skill's starter for individual projects. In an app, reuse its framework and components instead.

- Use system typography, tight display tracking, comfortable body leading, generous margins and a centered content column about 1100px wide. Prefer 16–18px body text. Use muted secondary text sparingly.
- Use quiet gray surfaces, hairline separators, 20–28px panel radii and subtle shadows only where elevation communicates something. Reserve blur for the navigation bar. Avoid gradient headlines, decorative blobs, emoji icons, excess pills, gratuitous animation and fake controls.
- Use one blue accent. Add teal or amber only for meaningful distinctions. Pair color with labels, icons or line styles. Use simple inline SVG strokes for icons.
- Default to system appearance, follow OS changes in system mode, and offer persistent Light / Dark / System controls. Support keyboard input, visible focus, reduced motion, readable contrast and mobile layouts.

## Make interactions explain something

For architecture diagrams, show the normal path first. When failure or comparison matters, use a compact segmented control to change scenarios in place. Keep node positions stable; update the actual paths, status labels and summary together. Distinguish optional from required edges, label the direction, and route connectors around text. Let readers select nodes to see details without losing context. On phones, prefer a labeled vertical flow over a shrunk desktop diagram. For static documents, skip interactions that don't add meaning.

## Verify and deliver

Open the finished file in a browser when available. Check desktop and phone widths, both themes, every scenario, keyboard focus, overflow, connector alignment and console errors. Inspect screenshots if possible. Fix any placeholder text or overlap. Report the file path and useful controls briefly, and distinguish browser checks from anything not tested.
