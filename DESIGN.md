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
| `--bg-parchment` | `#F6F2EA` | Primary page background (warm rice-paper ivory) |
| `--bg-linen` | `#EDE6D8` | Secondary section surface / subtle card elevation |
| `--bg-paper` | `#FCF9F3` | Elevated card / modal / placard surface |
| `--bg-lacquer` | `#171412` | Deep lacquerware dark surface (hero accents, footer, dark bands) |
| `--bg-lacquer-elevated` | `#231E1B` | Elevated dark card / interactive dark surface |
| `--ink-primary` | `#1C1917` | Primary body & heading ink on light surfaces |
| `--ink-secondary` | `#575049` | Supporting descriptions, metadata labels |
| `--ink-muted` | `#7A7167` | Captions, attribution notes, subtle dividers |
| `--ink-on-dark` | `#F5EFE6` | Primary text on lacquer dark surfaces |
| `--ink-on-dark-muted` | `#B8AEA2` | Secondary text on lacquer dark surfaces |

### Heritage Accent Tokens
| Token | Hex | Role |
|---|---|---|
| `--accent-bronze` | `#9E6B2B` | Primary CTA, active states, bronze-drum motif |
| `--accent-bronze-hover` | `#82561F` | Hover/pressed state for bronze CTA |
| `--accent-gold` | `#C89B54` | Subtle highlights on dark lacquer surfaces |
| `--accent-jade` | `#2E5A4B` | Cultural verification badge, Music Lab acoustic accent |
| `--accent-vermilion` | `#9E3B2B` | Traditional lacquer red for heritage seals & alerts |
| `--border-hairline` | `rgba(28, 25, 23, 0.12)` | Museum grid dividers & card hairlines |
| `--border-dark-hairline` | `rgba(245, 239, 230, 0.14)` | Hairlines on lacquer dark surfaces |

---

## 3. Typography

Typography must handle **Vietnamese diacritics** (`ă, â, đ, ê, ô, ơ, ư` and all tone marks) cleanly without fallback glyph jitter.

- **Display / Editorial Serif:** `'Cormorant Garamond', 'Noto Serif', Georgia, serif`
  - Used for museum titles, hero headlines, and instrument Vietnamese/English headings.
  - Weight: `500`, `600`, `700`; tight editorial tracking (`-0.02em` on large display).
- **UI & Body Sans-Serif:** `'Be Vietnam Pro', 'Inter', system-ui, -apple-system, sans-serif`
  - Purpose-built for Vietnamese diacritics; crisp at small metadata sizes.
  - Weight: `400`, `500`, `600`.
- **Technical / Acoustic Monospace:** `'JetBrains Mono', ui-monospace, SFMono-Regular, monospace`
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
