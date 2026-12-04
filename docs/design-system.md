# Design system and responsive behavior

## Contents

- [Preserved composition](#preserved-composition)
- [Visual decisions](#visual-decisions)
- [Breakpoints](#breakpoints)
- [Scrolling and motion](#scrolling-and-motion)
- [Review procedure](#review-procedure)
- [Common mistakes](#common-mistakes)

## Preserved composition

The original composition uses oversized headers, a full-width portrait area, floating technology illustrations, staggered three-column galleries with sticky section labels, and an asymmetric project showcase. Branding updates occupy these same areas. The nav and footer remain plain text links. Project screenshots replace template stock images in the cards and use containment to keep interfaces legible.

## Visual decisions

| Element | Source | Review observation |
| --- | --- | --- |
| Page title | One `h1` with tight tracking and a clamped size | Full name remains readable at narrow widths |
| Horizontal dividers | Existing dark bars in hero and galleries | Decorative, with no interaction |
| Gallery labels | Static white sticky panels | Their contrast and stacking stay visible during scroll |
| Technology illustrations | Existing `assetes/` PNGs | Empty alt attributes preserve readable biography order |
| Project screenshots | Upstream project documentation images | Descriptive alt identifies each project |
| Focus ring | Local `:focus-visible` | Two-pixel dark outline with four-pixel offset |
| Font | Tailwind preflight defaults and system fallbacks | No font CDN requests are expected |

## Breakpoints

```mermaid
flowchart TD
    Viewport[CSS viewport width] --> Small{760 px or narrower}
    Small -->|Yes| Stack[Stack navigation, hero, footer and project row]
    Small -->|No| Medium{1200 px or narrower}
    Medium -->|Yes| Scale[Reduce page gutters and constrain gallery tiles]
    Medium -->|No| Desktop[Retain original desktop composition]
    Stack --> Images[Scale portrait and preserve screenshot aspect ratio]
```

### Desktop

The headline remains oversized and the original horizontal whitespace, gallery offsets and project-card composition are visible. Keep a wide viewport in the review matrix because narrow viewports alone do not expose sticky offsets and page-level whitespace.

### Tablet

At 1200 pixels and below, the stylesheet reduces oversized side padding, constrains gallery tiles to their column width, shortens fixed gallery containers to the content, and reduces the horizontal gap in the project group. Use 820 pixels as a spot check where there is limited room without the full mobile stack.

### Mobile

At 760 pixels and below, flex groups stack. Navigation and metadata can wrap. Decorative skill images leave the narrow biography area. Galleries retain three columns, using smaller tiles and narrower spacing. Project cards occupy the available width. Verify a 390-pixel viewport and a second pass at 320 pixels to expose hard minimum widths.

## Scrolling and motion

The inherited scroll-dependent effect is CSS sticky positioning. The page has no authored keyframe animation, parallax script, smooth-scroll handler or animation timeline. A sticky title stays pinned while its section is within the viewport, then moves away when the parent ends.

```mermaid
stateDiagram-v2
    [*] --> InFlow
    InFlow --> Pinned: Top reaches viewport threshold
    Pinned --> Released: Container ends
    Released --> Pinned: Scroll back into container
    Pinned --> InFlow: Scroll above threshold
```

Any future nonessential movement needs a reduced-motion path. Check that turning on reduced motion in the operating system still leaves the current document readable and navigable.

## Review procedure

1. Open the baseline and modified page at matching dimensions and browser zoom.
2. Compare hero and portrait placement and image containers.
3. Navigate to the biography and inspect decorative icon collisions.
4. Scroll the two galleries and watch each header release at the section end.
5. Compare project card edges, wrapping and captions at each viewport.
6. Use the keyboard to reach every visible link and check the focus outline.

## Common mistakes

- Applying a global overflow hide can conceal horizontal content loss.
- Moving a sticky header outside its gallery changes the point at which it releases.
- Changing a project screenshot to `object-fit: cover` can crop the interface.
- Editing large desktop utility classes to fix mobile overflow can alter the intended desktop design.

See [accessibility](../ACCESSIBILITY.md) for the keyboard and contrast checklist.
