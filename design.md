# Design Guide

## Vibe

Bold and adventurous — like the Grand Line. Dark backgrounds make card art pop. Gold and red accents carry the One Piece energy. Every screen should feel like a captain's log, not a spreadsheet.

---

## Color Palette

| Role | Color | Hex |
|---|---|---|
| Background | Deep navy/charcoal | `#0D0F14` |
| Surface (cards, panels) | Dark slate | `#1A1D26` |
| Surface elevated | Slightly lighter slate | `#22263A` |
| Primary accent | One Piece red | `#C0392B` |
| Secondary accent | Gold | `#D4A017` |
| On-surface text | Off-white | `#E8E8EE` |
| Muted text | Warm grey | `#8A8A9A` |
| Outline / divider | Subtle border | `#2E3248` |

Card color chips use their real game colors (Red, Blue, Green, Yellow, Purple, Black).

---

## Typography

- **Headings** — bold, slightly wide tracking. Large card names should feel like chapter titles.
- **Body** — regular weight, comfortable line height (~1.5). Card effect text needs to be readable at a glance.
- **Labels / chips** — small caps or semi-bold, uppercase or title case. Never all-lowercase for labels.
- **Stat values** (Cost, Power, Life) — use a larger size or heavier weight than their labels.

---

## Component Patterns

### Cards (CardView in grid)
- Rounded corners (`borderRadius: 10`)
- Slight shadow or elevation to lift off background
- No text overlay on the card image — let the art breathe

### Chips (CardDetailScreen)
- Outlined style for metadata (card ID, type, rarity)
- Filled gold or red for price / highlighted info
- Real color fill for card color chips

### Stats row
- Bold label above a larger value — vertical layout per stat
- Vertical dividers between stats, not horizontal rules

### Buttons / CTAs
- Use icon buttons for add/remove collection actions
- FAB for create-deck action (keep it red)

### Lists
- Generous row height, clear hierarchy between title and subtitle
- Use `ListTile` leading icons or color accents to break up monotony

---

## Layout Principles

- **Responsive breakpoint at 600px**: narrow = stack vertically, wide = side-by-side
- Max content width ~900px on very wide screens — center-align with padding
- Images always maintain 421:600 aspect ratio
- Padding: `16px` standard, `8px` between tight siblings

---

## What to Avoid

- Pure black backgrounds (use deep navy instead)
- Bright white text on light backgrounds
- Flat grey placeholders without shape or label
- Cramped info rows — prefer whitespace over density
- Generic blue primary color — this is a One Piece app, lean into red and gold
