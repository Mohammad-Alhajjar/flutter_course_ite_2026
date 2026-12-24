---
name: "BookNest Admin"
description: "Enterprise Material Design 3 design system for the BookNest university library administration web platform, supporting English (LTR) and Arabic (RTL) across Light and Dark themes."
---

## Overview

BookNest Admin is a desktop-first enterprise web administration dashboard designed for university librarians and system administrators. Built on Material Design 3 principles, it communicates trust, academic professionalism, clarity, and operational efficiency.

The visual language pairs warm parchment grounds with deep forest green authority and subtle warm gold accents. It avoids decorative gradients, oversized cards, and excessive corner rounding in favor of crisp tabular density, clear surface hierarchy, and rapid administrative workflows suitable for Flutter Web implementation.

## Colors

The palette preserves the BookNest brand identity—Forest Green, Deep Green, Sage Green, and Warm Gold—paired with deliberately calibrated Light and Dark surface hierarchies and semantic status indicators.

- **Brand Anchors:** Forest Green (`#244C3B`) and Deep Green (`#183629`) anchor primary actions and active navigation states; Sage Green (`#789B83`) and Warm Gold (`#C49A59`) provide restrained secondary and academic highlight accents.
- **Light Theme:** Warm parchment background (`#F6F3EC`) beneath crisp white (`#FFFFFF`) sidebar and card surfaces, bordered by subtle sage-gray hairlines (`#E5E8E3`).
- **Dark Theme:** Deep botanical slate (`#121A17`) background with elevated card/sidebar surfaces (`#1D2923`) and interactive elevated surfaces (`#26352D`)—never pure black.
- **Semantic Status:** Success (`#2E7D32`), Warning (`#ED9D36`), Error (`#BA1A1A`), and Information (`#2879B8`) are reserved strictly for operational states, paired with accessible container tints and always accompanied by text or icon indicators.

```yaml
colors:
  forest-green: "#244C3B"
  deep-green: "#183629"
  sage-green: "#789B83"
  warm-gold: "#C49A59"
  success: "#2E7D32"
  on-success: "#FFFFFF"
  success-container: "#E8F5E9"
  on-success-container: "#1B5E20"
  warning: "#ED9D36"
  on-warning: "#281800"
  warning-container: "#FFF3E0"
  on-warning-container: "#604106"
  error: "#BA1A1A"
  on-error: "#FFFFFF"
  error-container: "#FFDAD6"
  on-error-container: "#93000A"
  info: "#2879B8"
  on-info: "#FFFFFF"
  info-container: "#E3F2FD"
  on-info-container: "#0D47A1"
  light:
    primary: "#244C3B"
    on-primary: "#FFFFFF"
    primary-hover: "#183629"
    primary-container: "#C0ECD5"
    on-primary-container: "#0D3728"
    secondary: "#446650"
    on-secondary: "#FFFFFF"
    secondary-container: "#E6EFE9"
    on-secondary-container: "#163724"
    tertiary: "#7A581E"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#F7EFE0"
    on-tertiary-container: "#432C00"
    background: "#F6F3EC"
    on-background: "#202923"
    surface: "#FFFFFF"
    surface-container-low: "#FAF8F4"
    surface-container: "#F0EDE5"
    surface-container-high: "#E6E3DA"
    on-surface: "#202923"
    on-surface-variant: "#6B756F"
    outline: "#6B756F"
    outline-variant: "#E5E8E3"
  dark:
    primary: "#A5D0BA"
    on-primary: "#0D3728"
    primary-hover: "#8AB49F"
    primary-container: "#244C3B"
    on-primary-container: "#C0ECD5"
    secondary: "#ABCFB5"
    on-secondary: "#163724"
    secondary-container: "#2F503C"
    on-secondary-container: "#C6ECD0"
    tertiary: "#EDBF7A"
    on-tertiary: "#432C00"
    tertiary-container: "#5D3F04"
    on-tertiary-container: "#FFDDAF"
    background: "#121A17"
    on-background: "#F3F5F1"
    surface: "#1D2923"
    surface-container-low: "#18221D"
    surface-container: "#23312A"
    surface-container-high: "#26352D"
    on-surface: "#F3F5F1"
    on-surface-variant: "#B2BDB5"
    outline: "#8B938D"
    outline-variant: "#35443B"
```

## Typography

BookNest Admin uses **Roboto** for English (LTR) interfaces, **IBM Plex Sans Arabic** for Arabic (RTL) interfaces, and **Roboto Mono** for ISBNs, transaction IDs, and tabular codes. All numerical metrics, dates, currency amounts, and table columns apply `tabular-nums` (`font-variant-numeric: tabular-nums`) for vertical alignment.

```yaml
typography:
  headline-lg:
    fontFamily: "Roboto"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 36px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Roboto"
    fontSize: 22px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: 0px
  title-lg:
    fontFamily: "Roboto"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Roboto"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0.1px
  body-md:
    fontFamily: "Roboto"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0.15px
  body-sm:
    fontFamily: "Roboto"
    fontSize: 13px
    fontWeight: 400
    lineHeight: 18px
    letterSpacing: 0.2px
  label-lg:
    fontFamily: "Roboto"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 20px
    letterSpacing: 0.1px
  label-md:
    fontFamily: "Roboto"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.4px
  label-sm:
    fontFamily: "Roboto"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 14px
    letterSpacing: 0.5px
  arabic-headline:
    fontFamily: "IBM Plex Sans Arabic"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 38px
    letterSpacing: 0px
  arabic-body:
    fontFamily: "IBM Plex Sans Arabic"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 22px
    letterSpacing: 0px
  mono-sm:
    fontFamily: "Roboto Mono"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0px
```

## Layout & Spacing

The application is structured as a desktop-first persistent shell targeting `1440×900`, `1366×768`, and `1920×1080` viewports, with responsive adaptation for tablet and smaller screens:
- **Persistent Sidebar:** `250px` expanded, `76px` collapsed (positioned on the left in English LTR, mirrored to the right in Arabic RTL).
- **Top Application Header:** `72px` fixed height containing breadcrumbs, global search trigger, notifications badge, language switcher (`EN` / `AR`), theme switcher (`Light` / `Dark` / `System`), and administrator profile menu.
- **Main Content Area:** `24px–32px` padding on a strict `4px` spacing increment grid.

```yaml
spacing:
  xs: 4px
  sm: 8px
  md: 12px
  lg: 16px
  xl: 20px
  2xl: 24px
  3xl: 32px
  sidebar-expanded: 250px
  sidebar-collapsed: 76px
  header-height: 72px
```

## Elevation & Depth

Hierarchy relies on **tonal surface layering** paired with **1px hairline borders** (`outline-variant`), avoiding heavy drop shadows or frosted glass blurs. Cards sit flush on the background (`#F6F3EC` in Light, `#121A17` in Dark) with `#FFFFFF` / `#1D2923` surfaces and `1px` borders. Modals, dropdowns, and tooltips use `#FFFFFF` / `#26352D` elevated surfaces with subtle ambient elevation (`0 4px 16px rgba(18, 26, 23, 0.08)`).

## Shapes

Corner radii are restrained and functional, avoiding oversized or pill-heavy containers except on status badges and avatars.

```yaml
rounded:
  xs: 4px
  sm: 6px
  DEFAULT: 8px
  md: 10px
  lg: 12px
  full: 9999px
```

## Motion & Micro-interaction

Transitions are crisp, functional, and understated—never decorative. Sidebar collapse/expand, tab switches, and hover states respond immediately without layout-thrashing animations.

```yaml
motion:
  state-change:
    duration: 120ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 200ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tone:** Authoritative, concise, and helpful—written for university librarians managing daily circulation and financial records.
- **Capitalization:** Title Case for page titles, navigation items, and table headers; Sentence case for subtitles, helper text, and confirmation messages.
- **Actions:** Verb-first labels (`Add New Book`, `Approve Request`, `Register Return`, `Export CSV`).
- **Formatting:** Tabular numerals (`tabular-nums`) for all counts, currency (`$1,240.50`), dates (`Dec 22, 2026`), ISBNs (`978-0-13-468599-1`), and IDs (`BRW-2026-0412`).
- **Bilingual Integrity:** Arabic RTL mode uses natural academic and library terminology (e.g., `لوحة التحكم`, `إدارة الكتب`, `إدارة الأعضاء`, `الإعارة والإرجاع`, `الحجوزات والمدفوعات`, `التقارير والتحليلات`) with `dir="rtl"` mirrored layouts.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Modal** → `@components/modal.html` — `modal-standard`, `modal-alert`, `modal-drawer`
- **Table** → `@components/table.html` — `table-standard`, `table-interactive`, `table-selectable`
- **Tabs** → `@components/tabs.html` — `tabs-horizontal`, `tabs-with-icon`
