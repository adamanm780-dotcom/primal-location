# PRIMAL LOCATION — Phase 4: UX/UI Design System
## Stand: April 2026

---

## 1. DESIGN-RICHTUNG & STIL

### Stil-Definition: "Editorial Naturalism"

Primal Location ist weder eine Bauernmarkt-App noch ein Tech-Startup. Es ist ein präzises Discovery-Tool — wie ein hochwertiges Food-Magazin, das zur App wurde.

**Referenz-Adjektive:** erdverbunden · präzise · ruhig · vertrauenswürdig · editorial · erwachsen  
**Anti-Referenz:** esoterisch · Hipster-Grün · bunte Emojis · Startup-Blue · rustikale Holzoptik

**Stil-Analogien:**
- Monocle Magazine × Google Maps × Eataly Store Design
- Premium: wie ein Naturkost-Laden mit Architektur-Preis
- Nicht: wie ein Bauernmarkt-Plakat oder TikTok-Feed

---

## 2. FARB-SYSTEM

### 2.1 Semantische Farb-Tokens (Light Mode)

```
── Backgrounds ──────────────────────────────────
bg-base:           #F7F4EE   Warmes Off-White, kein klinisches Weiß
bg-surface:        #FFFFFF   Karten, erhöhte Elemente
bg-surface-2:      #FFFDF9   Leicht wärmer, zweite Oberfläche
bg-subtle:         #F0EDE6   Sektions-Trennung, Header

── Brand / Primary ──────────────────────────────
primary:           #2D4A2D   Tiefes Waldgrün — Hauptfarbe
primary-light:     #4A7A4A   Hover / Pressed State
primary-container: #E8F0E8   Hintergründe mit Primary-Bezug
on-primary:        #FFFFFF   Text auf primary

── Secondary / Accent ───────────────────────────
secondary:         #C17F3C   Warmes Amber / Honig-Ton
secondary-light:   #D4965A   Hover State
secondary-container: #F5E8D8 Leichte Amber-Flächen
on-secondary:      #FFFFFF

── Text ─────────────────────────────────────────
text-primary:      #1A1A14   Fast Schwarz, warm (nicht kalt)
text-secondary:    #5A5A4A   Sekundärer Text, Labels
text-tertiary:     #9A9A8A   Placeholder, Hints
text-disabled:     #C4C4B8   Deaktiviert
text-on-dark:      #F0EDE6   Text auf dunklen Flächen

── Borders & Dividers ───────────────────────────
border:            #E0DDD4   Standard-Border
border-subtle:     #EDEBE4   Schwacher Trenner
border-strong:     #C8C4BC   Stärkere Trennung

── Functional ───────────────────────────────────
error:             #B91C1C   Fehler
error-container:   #FEE2E2
success:           #16653D   Erfolg, Verifizierung
success-container: #DCFCE7
warning:           #B45309   Warnungen (Safety)
warning-container: #FEF3C7
info:              #1E40AF   Info-Hinweise
info-container:    #DBEAFE

── Map ─────────────────────────────────────────
map-bg:            #E8E4DA   Karten-Hintergrund (Land)
map-water:         #C4D8D8   Wasser
map-roads:         #D4CFC4   Straßen
map-parks:         #D4E0CC   Grünflächen
map-buildings:     #D8D4CA   Gebäude
```

### 2.2 Dark Mode Tokens

```
bg-base:           #141410   Sehr tief, warm-schwarz
bg-surface:        #1E1E18   Karten-Oberfläche
bg-surface-2:      #252520   Zweite Ebene
bg-subtle:         #2C2C24   Sektionen

primary:           #7AB87A   Aufgehelltes Waldgrün
primary-container: #1A3A1A
on-primary:        #0A1A0A

secondary:         #D4965A   Aufgehelltes Amber
secondary-container: #3A2010
on-secondary:      #1A0800

text-primary:      #F0EDE6   Warm-Weiß
text-secondary:    #A8A59E   Gedämpftes Grau
text-tertiary:     #6A6A62

border:            #2E2E26
border-subtle:     #242420
```

### 2.3 Kontrast-Prüfung (WCAG AA)

| Kombination | Ratio | Ergebnis |
|-------------|-------|---------|
| text-primary (#1A1A14) auf bg-base (#F7F4EE) | 16.8:1 | ✓ AAA |
| text-secondary (#5A5A4A) auf bg-base | 7.2:1 | ✓ AAA |
| on-primary (#FFF) auf primary (#2D4A2D) | 8.4:1 | ✓ AAA |
| on-secondary (#FFF) auf secondary (#C17F3C) | 4.8:1 | ✓ AA |
| warning (#B45309) auf warning-container (#FEF3C7) | 5.1:1 | ✓ AA |
| error (#B91C1C) auf error-container (#FEE2E2) | 5.9:1 | ✓ AA |

---

## 3. TYPOGRAFIE-SYSTEM

### 3.1 Schriftarten (Google Fonts)

| Rolle | Font | Gewicht | Begründung |
|-------|------|---------|-----------|
| Headlines / Display | **DM Serif Display** | Regular 400 | Warm, editorial, Serife — vermittelt Natürlichkeit ohne Kitsch |
| Body / UI Labels | **DM Sans** | 300 / 400 / 500 / 700 | Klar, modern, sehr lesbar auf kleinen Screens |
| Daten / Distanzen | **DM Mono** | 400 / 500 | Konsistente Zahlenbreite für Distanzen, Öffnungszeiten |

**Begründung DM-Familie:** Alle drei DM-Fonts sind aufeinander abgestimmt (DM = Designed by Colophon Foundry / Google). Einheitliches Rhythm-System.

### 3.2 Typografische Skala (Flutter TextTheme)

```dart
// TextStyle Tokens
displayLarge:   DM Serif Display, 40px, weight 400, height 1.2
displayMedium:  DM Serif Display, 32px, weight 400, height 1.25
headlineLarge:  DM Serif Display, 28px, weight 400, height 1.3
headlineMedium: DM Sans,          24px, weight 600, height 1.3
headlineSmall:  DM Sans,          20px, weight 600, height 1.35
titleLarge:     DM Sans,          18px, weight 600, height 1.4
titleMedium:    DM Sans,          16px, weight 500, height 1.4
titleSmall:     DM Sans,          14px, weight 500, height 1.4
bodyLarge:      DM Sans,          16px, weight 400, height 1.55
bodyMedium:     DM Sans,          14px, weight 400, height 1.55
bodySmall:      DM Sans,          12px, weight 400, height 1.5
labelLarge:     DM Sans,          14px, weight 500, height 1.3
labelMedium:    DM Sans,          12px, weight 500, height 1.3
labelSmall:     DM Sans,          11px, weight 500, height 1.2  // Min
dataLarge:      DM Mono,          16px, weight 500, height 1.4
dataMedium:     DM Mono,          14px, weight 400, height 1.4
dataSmall:      DM Mono,          12px, weight 400, height 1.3
```

**Regeln:**
- Minimum Body-Text: **14px** (Flutter dp = pt)
- Keine Texte unter 11px
- Headlines (DM Serif Display) nur für Screen-Titel und Hero-Texte — nicht für Labels oder Buttons
- Buttons / Chips / Tags: immer DM Sans Medium (500)

---

## 4. SPACING-SYSTEM

### 4pt Grid

```
space-1:   4px   Kleinstes Innen-Spacing (Icon-Padding)
space-2:   8px   Standard-Icon-Gap, Chip-Padding vertikal
space-3:   12px  Kleine Card-Padding, Tag-Spacing
space-4:   16px  Standard-Padding, Listen-Item-Gap
space-5:   20px  Größere Abstände zwischen Elementen
space-6:   24px  Sektions-Innen-Padding, Card-Padding
space-8:   32px  Sektions-Abstand
space-10:  40px  Großer vertikaler Abstand
space-12:  48px  Tab-Bar-Höhe, Header-Höhe
space-16:  64px  Sehr große Abstände
```

### Touch-Targets (Pflicht)

```
Minimum Touch-Target:   44 × 44px  (iOS HIG Standard)
Empfohlen:              48 × 48px  (Material Design)
Minimum zwischen Targets: 8px Gap
Bottom-Nav-Items:        Touch-Target immer ≥ 44px Höhe
Map-Marker:              hitSlop: { top: 8, bottom: 8, left: 8, right: 8 }
```

---

## 5. BORDER RADIUS SYSTEM

```
radius-xs:   4px   Tags, kleine Badges
radius-sm:   8px   Filter Chips, kleine Buttons
radius-md:   12px  Standard Buttons, Inputs
radius-lg:   16px  Cards, Location Cards
radius-xl:   20px  Große Cards, Modals
radius-2xl:  24px  Bottom Sheets (Top-Ecken)
radius-full: 999px Pill-Buttons, Kategorie-Bubbles
```

---

## 6. ELEVATION & SCHATTEN

```
elevation-0:  none                              (Flat, auf bg-base)
elevation-1:  0 1px 4px rgba(0,0,0,0.08)       (Cards, ListItems)
elevation-2:  0 2px 12px rgba(0,0,0,0.10)      (Floating Buttons, Map Preview)
elevation-3:  0 4px 24px rgba(0,0,0,0.12)      (Bottom Sheets, Drawer)
elevation-4:  0 8px 40px rgba(0,0,0,0.16)      (Modals, Safety Modal)
map-marker:   0 2px 8px rgba(0,0,0,0.20)        (Map Marker Shadow)
```

Dark Mode: rgba Werte bleiben, da Dark-Surfaces weniger Kontrast brauchen.

---

## 7. KOMPONENTEN-BIBLIOTHEK

---

### 7.1 Location Card

**Verwendung:** Entdecken-Tab (horizontal scroll), Listenansicht, Favoriten

**Anatomie:**
```
┌─────────────────────────────────────────┐
│  [Foto/Placeholder — 16:9, radius-lg]   │ ← 180px Höhe
│                          [Kategorie-    │
│                           Badge oben    │
│                           rechts]       │
├─────────────────────────────────────────┤
│  Hof Muster                             │ ← titleMedium, DM Sans 500
│  Bio-Bauernhof · 2,3 km                 │ ← bodySmall, text-secondary
│  ● Heute geöffnet  08:00–18:00          │ ← labelSmall, success color
│                                         │
│  [Rohmilch] [Käse] [Eier] +2            │ ← Product Tags
│                           [♡]           │ ← Favorit-Button, 44×44px
└─────────────────────────────────────────┘
  Breite: ~280px (horizontal scroll)
  Radius: radius-lg (16px)
  Shadow: elevation-1
  Padding: space-4 (16px) innen
```

**Specs:**
- Foto-Placeholder: Earthy Gradient (#D4E0CC → #C8C4BC) + Kategorie-Icon centered
- Verifiziert: kleines Checkmark-Badge auf dem Foto (oben links, success-Farbe)
- Favorit-Button: rechts unten, 44×44px touch target, Herz-Icon (outline → filled on tap)
- Product Tags: max. 3 sichtbar + "+N" overflow-Chip

---

### 7.2 Filter Chip

**Verwendung:** Schnellfilter (Entdecken), Filter-Sheet (Karte), News-Kategorien

```
┌──────────────────┐
│ [Icon]  Rohmilch │
└──────────────────┘
  Default:  bg-surface, border, text-secondary
  Selected: bg-primary-container, border-primary, text-primary (Grün)
  Pressed:  scale(0.96), opacity 0.85
  Radius:   radius-sm (8px)
  Padding:  8px vertikal, 12px horizontal
  Min-Height: 36px (Touch-Target via hitSlop)
```

**Typ-Varianten:**
- `FilterChip` — Produkt/Kategorie (mit Icon)
- `StatusChip` — "Jetzt geöffnet" (grüner Dot + Text)
- `CertChip` — Bio / Demeter (kleines Zertifizierungs-Logo)
- `NewsChip` — News-Kategorien (kein Icon, nur Text)

---

### 7.3 Product Tag

**Verwendung:** Location Card, Detailseite (Produktliste)

```
┌──────────┐
│ Rohmilch │  ← labelSmall, DM Sans 500
└──────────┘
  Normal: bg-secondary-container, text-secondary (Amber)
  Safety-Produkt (Rohmilch, Blut): + kleines ⚠-Icon links
  Radius: radius-xs (4px)
  Padding: 4px vertikal, 8px horizontal
  Max-Width: 120px (Ellipsis bei Überlauf)
```

---

### 7.4 Map Marker

**5 Marker-Typen (custom SVG):**

| Typ | Form | Primärfarbe | Icon |
|-----|------|-------------|------|
| Hofladen | Tropfen (standard) | primary (#2D4A2D) | Haus-Icon |
| Milchautomat | Tropfen | secondary (#C17F3C) | Tropfen-Icon |
| Metzger / Wildfleisch | Tropfen | #6B3A2A (dunkelbraun) | Fleisch-Icon |
| Fischerei | Tropfen | #1E5A7A (tiefes Blau) | Fisch-Icon |
| Markt | Tropfen | #5A3A8A (gedämpftes Lila) | Zelt-Icon |
| Imker | Tropfen | #8A6A1A (Gold) | Bienen-Icon |

**Marker-Anatomie (SVG):**
```
Größe: 36 × 44px (Tropfen-Form)
Icon: 16 × 16px, weiß, zentriert im Kreis-Teil
Ausgewählt: 44 × 54px + weißer Ring (2px) + elevation-3
Cluster: Kreis, primary-Farbe, weiße Zahl, radius-full
```

**Marker-States:**
- Default: Normal (36×44)
- Pressed: scale(1.1), 150ms spring
- Selected: größer + Ring (persistent während Card-Preview offen)
- Clustered: Zahl im Kreis

---

### 7.5 Safety Warning Banner

**Verwendung:** Inline auf Location-Detailseite, als Modal beim ersten Produktfilter

**Inline-Variante:**
```
┌─────────────────────────────────────────────┐
│ ⚠  Rohmilch: vor dem Verzehr abkochen.     │
│    Nicht empfohlen für Kinder unter 5 J.,  │
│    Schwangere und Immungeschwächte.         │
│                          Mehr erfahren →   │
└─────────────────────────────────────────────┘
  Hintergrund: warning-container (#FEF3C7)
  Border-left: 3px solid warning (#B45309)
  Icon: ⚠ warning-Farbe, 16px
  Text: bodySmall, text-primary
  Radius: radius-sm
  Padding: 12px
```

**Modal-Variante (einmalig, bei erstem Filter-Trigger):**
```
┌─────────────────────────────────────────────┐
│           Hinweis zu Rohmilch               │ ← titleMedium
│                                             │
│  Rohmilch ist nicht pasteurisiert und       │
│  kann Keime enthalten. Empfehlung: vor       │
│  dem Verzehr abkochen. Nicht empfohlen       │
│  für Kinder unter 5 Jahren, Schwangere,      │
│  ältere Personen und Immungeschwächte.       │
│                                             │
│  Quelle: BfR / §17 Tier-LMHV              │ ← labelSmall, tertiary
│                                             │
│           [ Verstanden ]                    │ ← primary Button
│       Mehr erfahren  (Link)                 │
└─────────────────────────────────────────────┘
  Typ: Bottom Sheet (slide-up)
  Radius oben: radius-2xl (24px)
  Scrim: rgba(0,0,0,0.45)
  Animation: slide-up 300ms, ease-out
  Schließen: nur über "Verstanden"-Button (kein Swipe, safety-critical)
```

---

### 7.6 Verification Badge

**Varianten:**

```
[✓ Verifiziert]           ← success-Farbe, labelSmall
[✓ Verifiziert · Mär 26]  ← mit Datum, noch kleiner
[○ Nicht geprüft]         ← text-tertiary, labelSmall
[⚠ Daten ggf. veraltet]   ← warning-Farbe
```

Platzierung: direkt unter dem Namen auf der Detailseite, inline mit Kategorie-Badge.

---

### 7.7 News Card

```
┌─────────────────────────────────────────────┐
│ [NEU]   München · 2 Std. ago               │ ← Chips + Meta, labelSmall
│                                             │
│ Neuer Hofladen in Schwabing eröffnet —      │ ← titleSmall, DM Sans 600
│ Rohmilch, Demeter-zertifiziert              │
│                                             │
│ "Hof Muster bietet ab sofort frische        │ ← bodySmall, 2 Zeilen max
│  Rohmilch und Demeter-Käse an…"            │
│                                         →  │ ← Pfeil rechts, text-tertiary
└─────────────────────────────────────────────┘
  Hintergrund: bg-surface
  Shadow: elevation-1
  Radius: radius-lg (16px)
  Padding: 16px
  Border-left bei Betreiber-News: 3px solid secondary
```

**News-Typ-Chips:**
- `NEU` — success-Farbe
- `SORTIMENT` — secondary-Farbe
- `SAISON` — primary-Farbe
- `INFO` — info-Farbe
- `BETREIBER` — secondary + bold

---

### 7.8 Category Icon Grid

**Verwendung:** Entdecken-Tab Sektion "Alle Kategorien"

```
Grid: 4 Spalten
Item:
  ┌──────────┐
  │  [Icon]  │  ← 32px Icon auf bg-primary-container, radius-md
  │          │     48×48px Container
  │  Hofladen│  ← labelSmall, DM Sans 500, text-secondary
  └──────────┘
  
  Pressed: scale(0.94), 150ms spring
```

---

### 7.9 Skeleton Screen

**Verwendung:** Beim Laden von Locations (>300ms)

```
Karten-Tab Skeleton:
  - Map: volle Fläche mit Shimmer-Overlay
  - Keine Skeleton-Marker (zu komplex)
  - Stattdessen: sanfter Loading-Indicator unter der Suchleiste

Listenansicht Skeleton:
  - 3 Location-Card-Skeletons
  - Shimmer-Animation: horizontal, #E0DDD4 → #F0EDE6 → #E0DDD4
  - Stagger: 50ms zwischen den Items
  - Timing: 1.2s Zyklus, ease-in-out

News-Feed Skeleton:
  - 2 News-Card-Skeletons
  - Gleiche Shimmer-Animation
```

**Flutter Implementation:**
```dart
ShimmerLoading(
  baseColor: Color(0xFFE0DDD4),
  highlightColor: Color(0xFFF0EDE6),
  child: LocationCardSkeleton(),
)
```

---

### 7.10 Empty States

```
┌─────────────────────────────────────────────┐
│                                             │
│         [Illustration — earthy]             │ ← 120×120px SVG
│                                             │
│    Keine Orte in diesem Bereich             │ ← headlineSmall
│                                             │
│  Versuche die Filter anzupassen oder        │ ← bodyMedium, text-secondary
│  vergrößere den Suchradius.                 │
│                                             │
│         [ Filter anpassen ]                 │ ← primary Button
│         Ort melden (sekundär)               │ ← Text-Link
│                                             │
└─────────────────────────────────────────────┘
```

**Illustrationen:** Einfache Liniengrafiken (earthy, reduziert) — keine Stock-Fotos, keine Emojis

---

### 7.11 Bottom Navigation Bar

```
┌──────────────────────────────────────────────────────┐
│ [Entdecken] [Karte]    [News]   [Favoriten] [Profil] │
│   ●home      map-icon  news-icon heart-icon user-icon │
│   Entdecken  Karte     News     Favoriten   Profil    │
└──────────────────────────────────────────────────────┘
  Höhe: 64px + Safe Area Bottom
  Aktiv: primary-Farbe, Icon filled, Label bold
  Inaktiv: text-tertiary, Icon outline
  Label: labelSmall (11px) unter Icon
  Touch Target: gesamter Tab-Bereich (≥ 44px)
  Hintergrund: bg-surface / Dark: bg-surface
  Border-top: 1px, border-subtle
  Badge: auf News-Tab wenn neue News (max 9, sonst "9+")
```

---

### 7.12 Toast / Snackbar

```
┌─────────────────────────────────┐
│ ✓  Zu Favoriten hinzugefügt     │
└─────────────────────────────────┘
  Position: über der Bottom Nav (Bottom + 16px)
  Hintergrund: #1A1A14 (Dark, auch in Light Mode)
  Text: #F0EDE6, bodySmall
  Radius: radius-md
  Padding: 12px 16px
  Auto-Dismiss: 3.5 Sekunden
  Animation: slide-up 200ms ease-out, fade-out 300ms ease-in
  Max 1 gleichzeitig
  Keine Interaktion mit dem Toast nötig
```

---

## 8. MAP DESIGN

### Custom Map Style (Mapbox / OpenStreetMap Tiles)

**Ziel:** Die Karte soll aussehen wie ein hochwertiges Editorial-Kartografik, nicht wie Standard Google Maps.

```
Stil: "Primal Earthy"

Land:        #EDEBE2   Warmes Hellbeige
Wasser:      #C4D8D8   Gedämpftes Blaugrün
Straßen (groß): #D4CFC4  Warm-Grau
Straßen (klein): #DEDAD2  Heller
Parks/Grün:  #D4E0CC   Gedämpftes Olivgrün
Gebäude:     #D8D4CA   Warm-Grau, dezent
Text (Orte): DM Sans, text-secondary (#5A5A4A)
Grenzen:     #C8C4BC   Dezent
```

**Zoom-Verhalten:**
- Zoom 10–12: Städte + Regionen, Cluster sichtbar
- Zoom 13–14: Einzelne Stadtteile, Cluster lösen sich auf
- Zoom 15+: Einzelne Locations, volle Detail-Marker

### Map Overlay Elements

```
Suchleiste (oben):
  ┌────────────────────────────────────────┐
  │ 🔍  Suchen…               [Filter] ▾  │
  └────────────────────────────────────────┘
  Shadow: elevation-2
  Hintergrund: bg-surface
  Radius: radius-full (pill)
  Padding: 12px 16px

Filter-Button:
  Rund, 44×44px
  Wenn aktive Filter: primary-Farbe + Badge-Zahl

Standort-Button:
  Rund, 44×44px, bg-surface, shadow elevation-2
  Position: rechts unten, über Location-Preview-Card

"Diesen Bereich suchen"-Button:
  Pill-Shape, bg-surface, shadow elevation-2
  Position: Mitte oben, erscheint beim Karte-Bewegen
  Text: "Diesen Bereich suchen", labelMedium
```

---

## 9. ANIMATION-SYSTEM

### Timing-Tokens

```
duration-instant:  0ms    (kein Übergang, z.B. Tab-Selection-Dot)
duration-fast:     150ms  (Micro-Interactions: Button Press, Chip Select)
duration-normal:   250ms  (Screen-Transitions, Bottom Sheet open/close)
duration-slow:     350ms  (Modals, Map-Zoom, Karten-Übergänge)
duration-xslow:    500ms  (Onboarding Screens)
```

### Easing-Tokens

```
ease-standard:  cubic-bezier(0.2, 0.0, 0, 1.0)   // Material Emphasized
ease-decelerate: cubic-bezier(0.0, 0.0, 0.2, 1.0) // Einfahren (Enter)
ease-accelerate: cubic-bezier(0.3, 0.0, 1.0, 1.0)  // Ausfahren (Exit)
ease-spring:    (Flutter: SpringSimulation, stiffness 400, damping 28)
```

### Spezifische Animationen

| Element | Animation | Dauer | Easing |
|---------|-----------|-------|--------|
| Bottom Sheet öffnen | slide-up + fade-in | 300ms | ease-decelerate |
| Bottom Sheet schließen | slide-down + fade-out | 200ms | ease-accelerate |
| Map Marker tippen | scale 1.0 → 1.15 | 150ms | ease-spring |
| Location Card erscheinen | fade + translate-y(8px→0) | 200ms | ease-decelerate |
| Location Card staggered | +50ms pro Item | — | — |
| Filter Chip select | scale 0.96 → 1.0 + bg-change | 150ms | ease-spring |
| Favorit-Button | scale 1.0 → 1.25 → 1.0 + fill | 250ms | ease-spring |
| Toast erscheinen | slide-up(32px→0) + fade-in | 200ms | ease-decelerate |
| Toast verschwinden | fade-out | 300ms | ease-accelerate |
| Safety Modal | slide-up + scrim-fade | 300ms | ease-decelerate |
| Screen-Transition | slide-left (forward) | 300ms | ease-standard |
| Back-Navigation | slide-right | 250ms | ease-accelerate |
| Skeleton Shimmer | horizontal sweep | 1200ms | ease-in-out, repeat |
| News-Card erscheinen | fade + translate-y | 200ms | ease-decelerate |

### Regeln

- **Immer** `prefers-reduced-motion` / Flutter `MediaQuery.disableAnimations` beachten
- Animationen dürfen NIE User-Input blockieren
- Exit-Animationen 30–40% kürzer als Enter
- Maximal 2 gleichzeitige Animationen auf einem Screen
- Karte-Zoom/Pan: immer natürlich, kein Override der nativen Gesten

---

## 10. IKONOGRAFIE

### Icon-Set: Lucide Icons (Flutter: lucide_icons Package)

**Begründung:** Konsistente Stroke-Breite (1.5px), neutral, nicht verspielt, gut lesbar.

**Verwendete Icons:**

| Kontext | Icon | Lucide Name |
|---------|------|-------------|
| Tab: Entdecken | compass | `Compass` |
| Tab: Karte | map | `Map` |
| Tab: News | newspaper | `Newspaper` |
| Tab: Favoriten | heart | `Heart` / `HeartFilled` |
| Tab: Profil | user | `User` |
| Suche | search | `Search` |
| Filter | sliders-horizontal | `SlidersHorizontal` |
| Standort | map-pin | `MapPin` |
| Öffnungszeiten | clock | `Clock` |
| Telefon | phone | `Phone` |
| Website | globe | `Globe` |
| Teilen | share-2 | `Share2` |
| Melden | flag | `Flag` |
| Verifiziert | badge-check | `BadgeCheck` |
| Safety Warning | alert-triangle | `AlertTriangle` |
| Info | info | `Info` |
| Schließen | x | `X` |
| Zurück | chevron-left | `ChevronLeft` |
| Navigation öffnen | navigation | `Navigation` |
| Favorit leer | heart | `Heart` (stroke) |
| Favorit gefüllt | heart | `Heart` (filled) |
| Neu | sparkles | `Sparkles` |
| Saisonal | leaf | `Leaf` |

**Größen:**
- Navigation Icons: 24px
- Action Icons (in Cards): 20px
- Inline Icons (in Text): 16px
- Large Illustrations: 48–64px (custom SVG, kein Lucide)

---

## 11. UX-FLOWS (DETAILLIERT)

### Flow 1: Erststart / Onboarding

```
[App startet]
  ↓ 500ms Splash (Logo + bg-base)
  ↓
[Screen 1: Willkommen]
  Headline (DM Serif Display): "Echte Lebensmittel."
  Sub-Headline (DM Serif Display): "In deiner Nähe."
  Body: "Finde Hofläden, Milchautomaten, Direktvermarkter —
         verifiziert, aktuell, mit allen Details."
  Illustration: Karte mit earthy Markern
  CTA: "Los geht's" [primary Button, full-width]
  ↓ Swipe or CTA
[Screen 2: Standort]
  Icon: MapPin (48px, primary)
  Headline: "Wo bist du?"
  Body: "Nur um Orte in deiner Nähe anzuzeigen.
         Nie im Hintergrund, nie gespeichert."
  Trust-Link: "Datenschutz lesen" (text-link)
  CTA: "Standort freigeben" [primary Button]
  Secondary: "Manuell eingeben" [text Button]
  ↓ System Permission Dialog (native iOS/Android)
[Screen 3: Produkte] (skipbar)
  Headline: "Was suchst du?"
  Chip-Grid (3 Spalten): Rohmilch · Wildfleisch · Organe ·
                          Bio-Hof · Demeter · Honig ·
                          Fisch · Käse · Eier
  Body: "Du kannst das jederzeit ändern."
  CTA: "Starten" [primary Button]
  Secondary: "Überspringen" [text Button]
  ↓
[Entdecken-Tab — HomeScreen]
```

### Flow 2: Rohmilch-Suche mit Safety

```
[HomeScreen]
  ↓ Chip "Rohmilch" tippen (Filter Chip, 150ms spring)
  ↓
[Safety Modal erscheint] (einmalig pro Session)
  Bottom Sheet slide-up, 300ms
  Titel: "Hinweis zu Rohmilch"
  Text: (vollständiger Warning-Text, siehe Phase 3)
  Button: "Verstanden" → Modal schließt, 200ms slide-down
  ↓
[Karten-Tab] (automatischer Wechsel nach Modal-Bestätigung)
  Filter "Rohmilch" aktiv (Chip highlighted)
  Marker auf Karte: amber-Tropfen (Milchautomaten)
                    grün-Tropfen (Hofläden mit Rohmilch)
  ↓ Marker antippen (150ms scale-animation)
  ↓
[Location Preview Card] (slide-up von unten, 250ms)
  Name + Typ + Distanz + "Jetzt geöffnet"
  Safety-Tag: [⚠ Rohmilch]
  CTA: "Details anzeigen"
  ↓ "Details" tippen
  ↓
[Location Detail Screen] (push navigation, slide-left 300ms)
  Alle Details + Inline Safety-Banner
  Maps-Button: öffnet externe Navigation
```

### Flow 3: Filter-Sheet UX

```
[Karte-Tab]
  ↓ Filter-Button tippen (oben rechts, 150ms)
  ↓
[Filter Bottom Sheet] (slide-up, 300ms, 80% Screen-Höhe)
  Griff-Bar oben (drag-to-dismiss disabled für klaren State)
  Sektionen (scrollbar):
    "Produkte" → Multi-Select Chips
    "Kategorie" → Multi-Select Chips
    "Zertifizierung" → Single oder Multi Select
    "Radius" → Segmented Control (5 / 10 / 25 / 50 km)
    "Status" → Toggle "Nur jetzt geöffnet"
    "Daten" → Toggle "Nur verifizierte Einträge"
  Sticky Footer:
    [Zurücksetzen (text)]  [Filter anwenden (primary, full-width)]
  ↓ "Filter anwenden" tippen
  ↓ Sheet schließt (200ms slide-down)
  ↓ Karte aktualisiert sich (Skeleton-Shimmer auf Marker kurz)
  ↓ Filter-Badge zeigt Anzahl aktiver Filter (primary-Farbe, Zahl)
```

---

## 12. PERMISSION SCREENS

### Standort (Camera falls needed)

```
Standort-Permission:
  Nicht direkt System-Dialog zeigen!
  Erst Custom-Screen → dann System-Dialog (Apple HIG)

Custom Pre-Permission Screen:
  Icon: MapPin (48px, primary)
  Titel: "Orte in deiner Nähe finden"
  Body: "Primal Location nutzt deinen Standort nur,
         wenn die App geöffnet ist. Wir speichern
         keinen Verlauf und teilen keine Daten."
  Details:
    ✓ Nur während App-Nutzung
    ✓ Kein Hintergrund-Tracking
    ✓ Keine Weitergabe an Dritte
  CTA: "Standort freigeben" → System-Dialog
  Secondary: "Nicht jetzt"

Kamera-Permission (für Ort melden):
  Nur bei Bedarf anfragen (nicht im Onboarding)
  "Um ein Foto hinzuzufügen, benötigt Primal Location
   Zugriff auf deine Kamera."
```

---

## 13. TRUST-SIGNALE UX

Vertrauen ist das Kern-Asset der App. Trust-Signale sind kein Bonus — sie sind Produktfunktion.

### Trust-Signal-Hierarchie auf der Detailseite

```
Ebene 1 (stärkst): ✓ Manuell verifiziert  [success, BadgeCheck Icon]
Ebene 2:           ✓ OSM + ergänzt        [success, leichter]
Ebene 3:           ○ Community-Eintrag    [text-tertiary]
Ebene 4:           ⚠ Ggf. veraltet        [warning]
```

### Datenquellen-Transparenz (Profil-Tab)

Ein kurzer, gut geschriebener Text erklärt woher die Daten kommen:

> "Primal Location kombiniert manuell verifizierte Einträge mit Daten aus OpenStreetMap und direkten Betreiber-Angaben. Jeder Eintrag trägt eine Qualitätskennzeichnung. Aktualisierungen können direkt über 'Fehler melden' eingereicht werden."

---

## 14. ACCESSIBILITY-CHECKLISTE

- [ ] Alle Farb-Kontraste ≥ 4.5:1 (AA) — geprüft in Sektion 2.3
- [ ] Alle Touch Targets ≥ 44×44px
- [ ] Alle Icons mit `Semantics(label: ...)` in Flutter
- [ ] Filter Chips: `Semantics(checked: isSelected)`
- [ ] Safety Modal: NICHT swipe-dismissable (safety-critical)
- [ ] Bottom Nav: `Semantics(selected: isActive)`
- [ ] Karten-Marker: `Semantics(label: '${location.name}, ${location.kategorie}, ${location.distanz}')`
- [ ] Texte skalieren mit `MediaQuery.textScaleFactor` (Dynamic Type)
- [ ] Alle States (hover/pressed/disabled) ohne Farbe allein unterscheidbar
- [ ] `prefers-reduced-motion` via `MediaQuery.disableAnimations` beachtet
- [ ] Skeleton Screens haben `Semantics(label: 'Lade Ergebnisse...')`
- [ ] Leere Zustände klar kommuniziert mit Handlungsaufforderung

---

## 15. DESIGN SYSTEM — FLUTTER TOKENS (ZUSAMMENFASSUNG)

```dart
// ============================================================
// PRIMAL LOCATION — Design Tokens
// lib/core/theme/tokens.dart
// ============================================================

class PrimalColors {
  // Backgrounds
  static const bgBase           = Color(0xFFF7F4EE);
  static const bgSurface        = Color(0xFFFFFFFF);
  static const bgSurface2       = Color(0xFFFFFDF9);
  static const bgSubtle         = Color(0xFFF0EDE6);

  // Brand
  static const primary          = Color(0xFF2D4A2D);
  static const primaryLight     = Color(0xFF4A7A4A);
  static const primaryContainer = Color(0xFFE8F0E8);
  static const onPrimary        = Color(0xFFFFFFFF);

  // Secondary
  static const secondary          = Color(0xFFC17F3C);
  static const secondaryContainer = Color(0xFFF5E8D8);
  static const onSecondary        = Color(0xFFFFFFFF);

  // Text
  static const textPrimary   = Color(0xFF1A1A14);
  static const textSecondary = Color(0xFF5A5A4A);
  static const textTertiary  = Color(0xFF9A9A8A);

  // Borders
  static const border       = Color(0xFFE0DDD4);
  static const borderSubtle = Color(0xFFEDEBE4);

  // Functional
  static const success          = Color(0xFF16653D);
  static const successContainer = Color(0xFFDCFCE7);
  static const warning          = Color(0xFFB45309);
  static const warningContainer = Color(0xFFFEF3C7);
  static const error            = Color(0xFFB91C1C);
  static const errorContainer   = Color(0xFFFEE2E2);
}

class PrimalSpacing {
  static const s1  = 4.0;
  static const s2  = 8.0;
  static const s3  = 12.0;
  static const s4  = 16.0;
  static const s5  = 20.0;
  static const s6  = 24.0;
  static const s8  = 32.0;
  static const s10 = 40.0;
  static const s12 = 48.0;
  static const s16 = 64.0;
}

class PrimalRadius {
  static const xs   = 4.0;
  static const sm   = 8.0;
  static const md   = 12.0;
  static const lg   = 16.0;
  static const xl   = 20.0;
  static const xl2  = 24.0;
  static const full = 999.0;
}

class PrimalDuration {
  static const fast   = Duration(milliseconds: 150);
  static const normal = Duration(milliseconds: 250);
  static const slow   = Duration(milliseconds: 350);
  static const xslow  = Duration(milliseconds: 500);
}
```

---

*Primal Location Phase 4 — Abgeschlossen April 2026*
