# Accessibility

## Contents

- [Implemented affordances](#implemented-affordances)
- [Manual verification](#manual-verification)
- [Known limitations](#known-limitations)
- [Feedback](#feedback)

## Implemented affordances

| Area | Implementation |
| --- | --- |
| Landmarks | Main, accessible navigation label and footer |
| Headings | Primary identity heading, section titles, and project headings |
| Keyboard | Native focusable links with a visible outline |
| Reflow | Narrow breakpoint stacks the hero, navigation, footer and project row |
| Decorative media | Empty alt text for decorative illustrations and gallery photos |
| Informative media | Descriptive avatar and project screenshot alternatives |
| Contrast | Gallery headings use a darkened gray against a white backdrop |
| Motion | Sticky heading behavior follows scroll and no authored animation auto-plays |

## Manual verification

1. Visit the page with CSS and scripts enabled, then inspect it with third-party requests blocked.
2. Follow links with Tab, Shift+Tab and Enter and observe focus and anchor destinations.
3. Inspect visual order at 200% zoom and a narrow mobile viewport.
4. Use a screen reader to traverse headings, navigation and project links.
5. Check text and focus contrast against white backgrounds.
6. Enable reduced motion and confirm the current static experience remains readable.

## Known limitations

Visual review and structural checks do not establish conformance with any particular WCAG level. An independent assistive technology and cross-browser audit has not been completed. Very long unchanged gallery sections can require significant scrolling on larger viewports.

## Feedback

Share viewport, zoom, browser and assistive technology, plus the affected section and expected behavior. Use [support](SUPPORT.md) for routing.
