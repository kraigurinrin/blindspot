# Blindspot — Design System (`Design.md`)

> **Status:** Proposed Design System (v1.0)  
> **Scope:** Cross-platform visual identity & UI system for Blindspot (Web, Android, iOS, Windows)

---

## 1. Visual Direction & Brand Essence

**Blindspot** is a digital museum and acoustic laboratory dedicated exclusively to Vietnamese traditional musical instruments (*nhạc cụ dân tộc Việt Nam*).

The visual identity blends **museum-grade editorial restraint** with **tactile heritage craftsmanship**:
- **Sơn mài (Vietnamese Lacquerware) & Parchment:** Deep charcoal-lacquer darks paired with warm rice-paper / museum-plaster ivory surfaces.
- **Đông Sơn Bronze & Bamboo:** Muted antique bronze/gold accents (`#9A6B2F` / `#C49347`) and natural bamboo/jade tones (`#2D5A4C`) rather than neon SaaS gradients.
- **Editorial Typography & Breathing Room:** Generous whitespace, structured grid lines, museum-placard metadata badges, and clear bilingual parity (**Tiếng Việt / English**).
- **Acoustic Clarity:** Clean, high-contrast waveform and frequency motifs inspired by monochord (*Đàn Bầu*) harmonics and lithophone (*Đàn Đá*) resonance—never generic audio-player chrome.

### What Blindspot Explicitly Avoids
- Generic SaaS hero gradients, glowing glassmorphism, or dark-mode neon-purple/cyan palettes.
- Cluttered streaming-app carousels or fake social metrics.
- Unverified historical claims or decorative placeholder statistics.

---

## 2. Color Palette

All color tokens are designed for WCAG AA+ contrast in both **Gallery Light** (primary museum reading mode) and **Lacquer Dark** (accent/hero contrast bands).

### Surface & Ink Tokens
| Token | Hex | Role |
|---|---|---|
| `--cream` / `--bg-parchment` | `#FBF5E7` | Primary page background (warm cream) |
| `--bg-linen` | `#F3EBD8` | Secondary section surface / subtle card elevation |
| `--bg-paper` | `#FFFDF8` | Elevated card / modal / placard surface |
| `--coffee` / `--bg-lacquer` | `#3D2800` | Deep coffee-espresso dark surface (hero emblem, footer, dark bands) |
| `--mocha` / `--bg-lacquer-elevated` | `#604106` | Elevated dark card / interactive dark surface |
| `--ink` / `--ink-primary` | `#000000` | Primary body & heading ink on light surfaces |
| `--ink-secondary` | `#3D2800` | Coffee editorial headings, supporting descriptions |
| `--ink-muted` | `#604106` | Mocha captions, metadata labels, attribution notes |
| `--ink-on-dark` | `#FBF5E7` | Cream primary text on coffee dark surfaces |
| `--ash` / `--ink-on-dark-muted` | `#C4C4C4` | Secondary muted text on coffee dark surfaces |

### Accent Tokens
| Token | Hex | Role |
|---|---|---|
| `--accent-bronze` (`--coffee`) | `#3D2800` | Primary CTA, active states, editorial emphasis |
| `--accent-bronze-hover` (`--mocha`) | `#604106` | Hover/pressed state for coffee CTA |
| `--tangerine` / `--accent-gold` | `#FF7B02` | High-contrast highlights & progress bars on dark coffee surfaces |
| `--cobalt` | `#1673FF` | Reference cobalt highlight token |
| `--accent-jade` / `--accent-vermilion` | `#604106` | Harmonized mocha classification & status badges on cream surfaces |
| `--border-hairline` | `rgba(61, 40, 0, 0.22)` | Crisp editorial grid dividers & card hairlines |
| `--border-strong` | `#000000` | Strong ink hairlines & button outlines |
| `--border-dark-hairline` | `rgba(251, 245, 231, 0.22)` | Hairlines on coffee dark surfaces |

---

## 3. Typography

Typography must handle **Vietnamese diacritics** (`ă, â, đ, ê, ô, ơ, ư` and all tone marks) cleanly without fallback glyph jitter.

- **Display / Headings Sans-Serif:** `'Space Grotesk', ui-sans-serif, system-ui, -apple-system, 'Segoe UI', sans-serif`
  - Used for museum titles, hero headlines, and instrument Vietnamese/English headings.
  - Weight: `400`, `500`, `600`, `700`; tight geometric tracking (`-0.045em` to `-0.05em` on large display, line-height `0.98`–`1.1`).
- **UI & Body Sans-Serif:** `'Inter', ui-sans-serif, system-ui, -apple-system, 'Segoe UI', sans-serif`
  - Clean Vietnamese diacritics and high legibility at small metadata sizes.
  - Weight: `400`, `500`, `600`, `700`; subtle `-0.015em` tracking.
- **Technical / Acoustic Monospace:** `'JetBrains Mono', ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace`
  - Used for frequency readouts (`Hz`), tuning intervals, classification IDs, and museum catalog codes.

### Type Scale (Fluid / Responsive)
| Role | Size | Line Height |
|---|---|---|
| Hero Display (`h1`) | `clamp(2.35rem, 4.8vw, 4.25rem)` | `1.08` |
| Section Heading (`h2`) | `clamp(1.75rem, 3vw, 2.65rem)` | `1.16` |
| Card Title (`h3`) | `1.35rem` | `1.25` |
| Body Lead | `1.125rem` | `1.65` |
| Body Default | `1rem` | `1.65` |
| Museum Metadata / Label | `0.75rem` (uppercase, `0.08em` tracking) | `1.4` |

---

## 4. Spacing, Layout & Grid

- **Max Content Width:** `1240px` (`--container-max`), centered with `clamp(1.25rem, 4vw, 3rem)` horizontal padding.
- **Spacing Scale (4px / 8px base):** `4, 8, 12, 16, 24, 32, 48, 64, 96, 128px`.
- **Section Rhythm:** Generous vertical breathing room (`clamp(4rem, 8vw, 7rem)` between major sections) separated by subtle `1px` museum hairlines where appropriate.
- **Border Radius:** Sharp-editorial `2px`–`6px` for cards and buttons; `999px` only for compact filter pills or status badges.

### Responsive Breakpoints
- **Mobile (`< 640px`):** Single-column flow, collapsible drawer navigation, stacked hero CTA buttons, horizontally scrollable or stacked instrument cards.
- **Tablet (`640px – 1023px`):** 2-column instrument & region grids, compact top navigation.
- **Desktop (`>= 1024px`):** Asymmetric editorial hero (7/5 split), 3-column featured instrument gallery, 4-column category/region matrix, 2-column lab & AI preview panels.

---

## 5. Component & Interaction Principles

1. **Museum Placard Cards:** Every instrument card presents:
   - Custom vector/visual motif or verified photograph (clearly labeled if illustrative/temporary).
   - Vietnamese name (primary) + English subtitle + Hornbostel–Sachs / traditional classification badge.
   - Concise, non-fabricated cultural/acoustic summary.
   - Clear affordance indicating upcoming destination (`Coming in Museum Phase` / disabled or preview state — never fake a working detail page).
2. **Bilingual Switch (`VI | EN`):** Persistent in the top navigation bar; switches all UI copy, headings, and instrument metadata cleanly without page reload.
3. **Honest Affordances:** Features belonging to future phases (3D Explorer, Music Lab interactive tools, AI Recognition inference) are clearly marked as **Preview / Roadmap** so users are never misled by dead or faked controls.
4. **Accessibility:**
   - Visible `:focus-visible` outlines (`2px solid var(--accent-bronze)`).
   - Semantic landmarks (`<header>`, `<nav>`, `<main>`, `<section>`, `<footer>`).
   - Full keyboard navigation for language toggle, mobile menu drawer, and interactive preview tabs.
   - Respect `prefers-reduced-motion: reduce`.
