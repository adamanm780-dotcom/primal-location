# PRIMAL LOCATION — Phase 7: Screen-by-Screen Konzept
## Stand: April 2026 | 22 Screens

---

## SCREEN-ÜBERSICHT

| # | Screen | Tab / Flow | Priorität |
|---|--------|-----------|-----------|
| 01 | Splash Screen | Launch | MVP |
| 02 | Onboarding 1 — Willkommen | Onboarding | MVP |
| 03 | Onboarding 2 — Standort | Onboarding | MVP |
| 04 | Onboarding 3 — Produkte | Onboarding | MVP |
| 05 | Entdecken (Home) | Tab 1 | MVP |
| 06 | Karte | Tab 2 | MVP |
| 07 | Filter Sheet | Tab 2 / Modal | MVP |
| 08 | News Feed | Tab 3 | MVP |
| 09 | News Detail | Tab 3 | MVP |
| 10 | Favoriten | Tab 4 | MVP |
| 11 | Profil & Einstellungen | Tab 5 | MVP |
| 12 | Safety Info Detail | Tab 5 | MVP |
| 13 | Location Detail | Modal / Push | MVP |
| 14 | Suche | Overlay | MVP |
| 15 | Safety Modal | Overlay | MVP |
| 16 | Ort melden | Flow | MVP |
| 17 | Location Preview Card | Map Overlay | MVP |
| 18 | Kategorie-Ergebnisse | Entdecken-Flow | MVP |
| 19 | Leerer Zustand — Karte | Edge Case | MVP |
| 20 | Offline-Zustand | Edge Case | MVP |
| 21 | Datenquellen & Methodik | Profil-Flow | MVP |
| 22 | Betreiber-Landingpage | Profil-Flow | V2 hint |

---

## SCREEN 01 — SPLASH SCREEN

**Ziel:** App laden, Brand-Eindruck setzen, Initialzustand prüfen.

**Layout:**
```
┌─────────────────────────────────┐
│                                 │
│                                 │
│         PRIMAL                  │
│         LOCATION                │  ← DM Serif Display, 40px, Weiß
│                                 │
│    ─────────────────────        │  ← Divider-Linie, dünn
│                                 │
│  Natürliche Lebensmittel.       │  ← DM Sans, 16px, warm-weiß/70%
│  Direkt vom Erzeuger.           │
│                                 │
│                                 │
└─────────────────────────────────┘
  Hintergrund: primary (#2D4A2D)
  Dauer: 1.2s max
  Animation: Logo fade-in 400ms, tagline fade-in +200ms stagger
```

**UX-Prinzip:** Kurz, markant, kein Ladebalken sichtbar. Brand-Moment nutzen.

**Interaktionen:** Keine. Vollautomatisch.

**Logik:**
- Prüft `hasCompletedOnboarding` (SharedPreferences)
- Prüft Supabase Auth Session (V2)
- Navigiert zu `/onboarding` oder `/discover`

**Edge Cases:**
- Supabase nicht erreichbar → direkt zu Discover mit Offline-State
- Erstes Starten → immer zu Onboarding

---

## SCREEN 02 — ONBOARDING 1: WILLKOMMEN

**Ziel:** Nutzer abholen, Kernversprechen kommunizieren, Neugierde wecken.

**Layout:**
```
┌─────────────────────────────────┐
│                                 │
│  [SVG Illustration]             │  ← Karte mit earthy Marker-Punkten
│  (zentriert, 60% Bildschirmhöhe)│
│                                 │
├─────────────────────────────────┤
│                                 │
│  Echte Lebensmittel.            │  ← DM Serif Display, 36px
│  In deiner Nähe.                │
│                                 │
│  Finde Hofläden, Milchautomaten,│  ← DM Sans, 16px, text-secondary
│  Direktvermarkter und mehr —    │
│  verifiziert und aktuell.       │
│                                 │
│  ● ○ ○                          │  ← Progress Dots
│                                 │
│  ┌─────────────────────────┐    │
│  │      Los geht's         │    │  ← Primary Button
│  └─────────────────────────┘    │
│                                 │
└─────────────────────────────────┘
```

**UX-Prinzip:** Einzige Handlungsoption, kein Skip-Link auf Screen 1. Nutzer muss aktiv zustimmen.

**Interaktionen:**
- Tap "Los geht's" → Screen 2 (slide-left, 300ms)
- Swipe-left → Screen 2

**Edge Cases:**
- Sehr kleines Gerät (iPhone SE): Illustration verkleinern, Text bleibt lesbar (min. 14px)

---

## SCREEN 03 — ONBOARDING 2: STANDORT

**Ziel:** Standortberechtigung erklären und anfragen. Vertrauen aufbauen BEVOR der System-Dialog erscheint.

**Layout:**
```
┌─────────────────────────────────┐
│                                 │
│        [MapPin Icon]            │  ← 56px, primary-Farbe
│                                 │
│  Darf Primal Location           │  ← DM Serif Display, 28px
│  deinen Standort nutzen?        │
│                                 │
│  Nur um Orte in deiner Nähe     │  ← bodyLarge, text-secondary
│  zu zeigen. Nie im Hintergrund, │
│  nie gespeichert.               │
│                                 │
│  ┌──────────────────────────┐   │
│  │ ✓  Nur bei App-Nutzung   │   │  ← Trust-Zeile 1, labelMedium
│  │ ✓  Kein Hintergrund-     │   │  ← Trust-Zeile 2
│  │    Tracking              │   │
│  │ ✓  Keine Weitergabe      │   │  ← Trust-Zeile 3
│  └──────────────────────────┘   │
│                                 │
│     Datenschutz lesen →         │  ← Text-Link, labelSmall
│                                 │
│  ● ● ○                          │
│                                 │
│  ┌──────────────────────────┐   │
│  │   Standort freigeben     │   │  ← Primary Button → System-Dialog
│  └──────────────────────────┘   │
│                                 │
│  Manuell eingeben               │  ← Text-Button (Fallback)
│                                 │
└─────────────────────────────────┘
```

**UX-Prinzip:** Apple HIG: immer Pre-Permission Screen vor System-Dialog. Vertrauen > Conversion.

**Interaktionen:**
- "Standort freigeben" → iOS/Android System-Dialog → bei Zustimmung Screen 3
- "Manuell eingeben" → TextField für Ort-Eingabe (PLZ oder Stadt) → Screen 3
- "Datenschutz lesen" → In-App WebView / Safari

**Edge Cases:**
- Nutzer lehnt Permission ab → "Standort manuell eingeben"-Flow
- Zweimalige Ablehnung (iOS) → Link zu Einstellungen anzeigen
- Bereits erlaubt (Re-Onboarding) → Screen 3 direkt

---

## SCREEN 04 — ONBOARDING 3: PRODUKTPRÄFERENZEN

**Ziel:** Personalisierung vorbereiten (welche Produkte interessieren), Nutzer aktivieren.

**Layout:**
```
┌─────────────────────────────────┐
│                                 │
│  Was suchst du?                 │  ← DM Serif Display, 28px
│                                 │
│  Du kannst das jederzeit        │  ← bodyMedium, text-secondary
│  in den Einstellungen ändern.   │
│                                 │
│  ┌──────────┐ ┌──────────┐      │
│  │ Rohmilch │ │Wildfleisch│     │  ← 3-Spalten Chip-Grid
│  └──────────┘ └──────────┘      │  ← Selected: primary-bg, grün
│  ┌──────────┐ ┌──────────┐      │
│  │ Innereien│ │   Fisch   │     │
│  └──────────┘ └──────────┘      │
│  ┌──────────┐ ┌──────────┐      │
│  │  Bio-Hof │ │  Demeter  │     │
│  └──────────┘ └──────────┘      │
│  ┌──────────┐ ┌──────────┐      │
│  │  Honig   │ │   Käse    │     │
│  └──────────┘ └──────────┘      │
│  ┌──────────┐ ┌──────────┐      │
│  │   Eier   │ │Fermentiert│     │
│  └──────────┘ └──────────┘      │
│                                 │
│  ● ● ●                          │
│                                 │
│  ┌──────────────────────────┐   │
│  │   Starten                │   │  ← Primary Button
│  └──────────────────────────┘   │
│                                 │
│  Überspringen                   │  ← Text-Button
│                                 │
└─────────────────────────────────┘
```

**UX-Prinzip:** Keine Pflicht (Überspringen immer sichtbar). Selection = sofortige visuelle Bestätigung (scale + bg-Wechsel, 150ms spring).

**Interaktionen:**
- Chip tippen → toggled (selected/unselected), spring-Animation
- "Starten" → Präferenzen in SharedPreferences speichern → Discover-Tab
- "Überspringen" → direkt zu Discover-Tab ohne Speicherung

**Edge Cases:**
- 0 Chips ausgewählt + "Starten" → gültig (zeigt alle Locations)
- Alle Chips ausgewählt → gültig

---

## SCREEN 05 — ENTDECKEN (HOME)

**Ziel:** Erster Eindruck nach Onboarding. Discovery ohne klares Suchziel. Nutzer wird verführt zu erkunden.

**Layout:**
```
┌─────────────────────────────────┐
│ Primal Location        [🔍]     │  ← AppBar, DM Serif Display 22px
├─────────────────────────────────┤
│ Du bist in München              │  ← labelMedium, text-secondary
│ 47 Orte in deiner Nähe →        │  ← labelSmall, text-tertiary
├─────────────────────────────────┤
│ [Rohmilch][Wildfleisch][Organe] │  ← Horizontale Schnellfilter-Chips
│ [Bio-Hof][Demeter][Jetzt offen] │     (scrollbar, kein Wrap)
├─────────────────────────────────┤
│ In deiner Nähe                  │  ← titleMedium + "Alle zeigen →"
│ ┌──────────┐ ┌──────────┐       │
│ │[Foto]    │ │[Foto]    │       │  ← Location Cards horizontal scroll
│ │Hof Muster│ │Milch AG  │       │     280px breit, gap 12px
│ │2,3 km    │ │4,1 km    │       │
│ └──────────┘ └──────────┘       │
├─────────────────────────────────┤
│ 🍂 Saisonal jetzt verfügbar     │  ← titleMedium + leaf icon
│ ┌──────────┐ ┌──────────┐       │
│ │Wildfleisch│ │Frühj.-  │       │
│ │Saison ↑  │ │ milch   │       │
│ └──────────┘ └──────────┘       │
├─────────────────────────────────┤
│ Neu hinzugefügt                 │  ← titleMedium + "Alle →"
│ ┌─────────────────────────────┐ │
│ │[NEU] Hof Sonnenhang · Wien  │ │  ← Mini-News-Card
│ │Demeter-Hof mit Rohmilch...  │ │
│ └─────────────────────────────┘ │
├─────────────────────────────────┤
│ Alle Kategorien                 │  ← titleMedium
│ [🏡][🥛][🐟][🌿][🛖][🍯]      │  ← 3×2 Category Grid
│ Hofladen Milch Fisch Bio Markt Honig│
└─────────────────────────────────┘
  [Entdecken] [Karte] [News] [Favoriten] [Profil]
```

**UX-Prinzip:** Immer Inhalt sichtbar, kein leerer Screen. Top-Down-Hierarchy: Nah → Saisonal → Neu → Kategorien.

**Interaktionen:**
- Schnellfilter-Chip tippen → Safety-Modal (wenn Rohmilch/Wildfleisch/Blut) → Karten-Tab mit Filter
- Location Card tippen → Location-Detail-Screen
- "Alle zeigen →" → Listenansicht aller Locations in Nähe
- Kategorie-Icon tippen → Kategorie-Ergebnis-Screen
- Suchicon tippen → Suche-Overlay

**Edge Cases:**
- Standort nicht verfügbar: "Standort wird ermittelt…" Banner statt Ortsnamen
- 0 Locations in Nähe: Empty-State-Sektion statt Karten-Row
- Sehr ländliche Region: "In einem Umkreis von 25 km: 3 Orte" — Radius-Hinweis

---

## SCREEN 06 — KARTE

**Ziel:** Räumliche Übersicht. Primärer Discovery-Screen für räumlich denkende Nutzer.

**Layout:**
```
┌─────────────────────────────────┐
│ ┌─────────────────────────────┐ │
│ │ 🔍  Suchen…    [Filter] ▾  │ │  ← Floating Search Bar, elevation-2
│ └─────────────────────────────┘ │
│                                 │
│  [Earthy Custom Map]            │
│                                 │
│    🟢 Hof Muster                │  ← Grüne Tropfen = Hofladen
│                                 │
│   🟡 Milchautomat               │  ← Amber Tropfen = Automat
│              🟢                 │
│        3                        │  ← Cluster-Kreis
│                                 │
│                      [📍]       │  ← Standort-Button, elevation-2
│                                 │
│                                 │
│  ┌──────── Diesen Bereich ────┐ │  ← Erscheint nach Karte bewegen
│  │     suchen                 │ │
│  └────────────────────────────┘ │
│                                 │
│  [Aktiver Filter: Rohmilch ×]   │  ← Filter-Chips wenn aktiv
└─────────────────────────────────┘
  [Entdecken] [●Karte] [News] [Favoriten] [Profil]
```

**UX-Prinzip:** Karte gehört dem Nutzer — keine aufdringlichen Overlays. Elemente minimalistisch.

**Interaktionen:**
- Marker tippen → Location Preview Card (Bottom) + Marker vergrößert
- Karte bewegen → "Diesen Bereich suchen"-Button erscheint (nach 300ms Stillstand)
- Filter-Button → Filter-Sheet (Screen 07)
- Cluster tippen → Zoom-In auf Cluster-Bereich
- Pinch-Zoom / Pan → native Gesten, kein Override
- Standort-Button → zentriert auf GPS-Position

**Edge Cases:**
- Keine Locations in View: "Kein Ergebnis hier — Filter anpassen?" Snackbar
- Kein GPS: Standort-Button deaktiviert, Karte zeigt letzten bekannten Ort
- Sehr hoher Zoom-Out (ganzes Land): Alle Locations geclustert, keine Detail-Marker
- Offline: Karte-Tiles aus Cache, Marker-Daten aus Hive-Cache, Banner "Offline"

---

## SCREEN 07 — FILTER SHEET

**Ziel:** Präzise Filterung der Karten-Ergebnisse nach Produkt, Kategorie, Zertifizierung, Radius, Status.

**Layout (Bottom Sheet, 85% Höhe):**
```
┌─────────────────────────────────┐
│         ───────                 │  ← Griff-Indikator
│  Filter                [×]      │  ← titleLarge + Close-Button
├─────────────────────────────────┤
│ Produkte                        │  ← titleSmall, text-secondary
│ [Rohmilch⚠][Wildfleisch⚠]      │  ← Multi-Select Chips
│ [Organe][Fisch][Käse][Eier]     │
│ [Honig][Fermentiert][Knochen]   │
│ [Blut⚠][Colostrum]              │
├─────────────────────────────────┤
│ Kategorie                       │
│ [Bio-Bauernhof][Demeter-Hof]    │
│ [Hofladen][Milchautomat]        │
│ [Metzger][Fischerei][Markt]     │
│ [Imker][Direktvermarkter]       │
├─────────────────────────────────┤
│ Zertifizierung                  │
│ [Bio][Demeter][Naturland]       │
│ [Bioland][Biokreis]             │
├─────────────────────────────────┤
│ Radius                          │
│ [5 km][10 km][●25 km][50 km]   │  ← Segmented Control
├─────────────────────────────────┤
│ Status                          │
│ Nur jetzt geöffnet    [Toggle]  │
│ Nur verifizierte      [Toggle]  │
├─────────────────────────────────┤
│ ┌────────────┐ ┌──────────────┐ │
│ │Zurücksetzen│ │Filter anwenden│ │  ← Sticky Footer
│ └────────────┘ └──────────────┘ │
└─────────────────────────────────┘
```

**UX-Prinzip:** Filter sind sofort sichtbar wieviele aktiv sind (Badge auf Filter-Button in Karte). Zurücksetzen immer erreichbar.

**Interaktionen:**
- Chip antippen → Toggle, 150ms spring-Animation
- Radius Segmented Control → direkte Auswahl
- Toggle → Boolean umschalten
- "Filter anwenden" → Sheet schließt (200ms), Karte aktualisiert
- "Zurücksetzen" → alle Filter cleared, Karte aktualisiert sofort
- Sheet-Swipe-Down → schließt (Swipe-Dismiss erlaubt, da kein safety-critical)
- ⚠-Chips (Rohmilch etc.) → tippen löst Safety-Modal aus VOR dem Aktivieren des Filters

**Edge Cases:**
- Kombination ergibt 0 Ergebnisse → "Keine Orte mit diesen Filtern" direkt im Sheet anzeigen (bevor man appliert)
- Alle Chips einer Sektion ausgewählt = wie kein Filter (semantisch alle = kein Filter)

---

## SCREEN 08 — NEWS FEED

**Ziel:** Aktuelle Nachrichten aus der Welt der natürlichen Lebensmittel. Retention-Anker für tägliche Nutzer.

**Layout:**
```
┌─────────────────────────────────┐
│ News                    [🔍]    │  ← AppBar, DM Serif Display
├─────────────────────────────────┤
│ [Alle][Neu][Sortiment][Saison]  │  ← Filter-Chips, horizontal scroll
│ [Regional][Info]                │
├─────────────────────────────────┤
│ ┌─────────────────────────────┐ │
│ │ [Hero-Foto]                 │ │  ← Hero-Card, 200px Höhe
│ │ [NEU] · München · 2h        │ │
│ │ Neuer Demeter-Hof in        │ │  ← titleLarge, DM Serif
│ │ Schwabing eröffnet          │ │
│ └─────────────────────────────┘ │
├─────────────────────────────────┤
│ ┌─────────────────────────────┐ │
│ │[SAISON] Bayern · 1 Tag      │ │  ← Standard News Card
│ │Wildfleisch-Saison startet — │ │
│ │12 neue Anbieter verfügbar   │ │
│ └─────────────────────────────┘ │
│ ┌─────────────────────────────┐ │
│ │[SORTIMENT] Wien · 3 Tage    │ │
│ │Hof Sonnenhang: jetzt auch   │ │
│ │Rohmilchkäse erhältlich      │ │
│ └─────────────────────────────┘ │
│ ┌─────────────────────────────┐ │
│ │[BETREIBER] ★ · 5h           │ │  ← Betreiber-News mit Stern-Icon
│ │Hof Muster: Ab Freitag wieder│ │
│ │frischer Käse in 3 Sorten    │ │
│ └─────────────────────────────┘ │
└─────────────────────────────────┘
  [Entdecken] [Karte] [●News] [Favoriten] [Profil]
```

**UX-Prinzip:** Chronologisch, geo-relevante News zuerst. Hero-Card für wichtigste Story. Typ-Chips für schnelles Filtern.

**Interaktionen:**
- News-Card tippen → News Detail Screen (Screen 09)
- Typ-Chip tippen → Filter auf diesen Typ
- Pull-to-Refresh → Neue News laden
- Badge auf Tab: verschwindet nach Öffnen des Tabs

**Edge Cases:**
- Keine News für Region: "Keine aktuellen News für deine Region. Standort prüfen?" + Link
- Nur ältere News (>7 Tage): Timestamp zeigt konkretes Datum statt "7 Tage"
- Offline: "Keine Verbindung — News nicht verfügbar" Empty State

---

## SCREEN 09 — NEWS DETAIL

**Ziel:** Vollständige Darstellung einer Nachricht. Optionaler Sprung zur verknüpften Location.

**Layout:**
```
┌─────────────────────────────────┐
│ ← Zurück              [Teilen]  │  ← NavigationBar
├─────────────────────────────────┤
│ [Hero-Foto — 220px]             │
├─────────────────────────────────┤
│ [NEU] · München                 │  ← Typ-Chip + Region-Tag
│                                 │
│ Neuer Demeter-Hof in            │  ← displaySmall, DM Serif Display
│ Schwabing eröffnet              │
│                                 │
│ 1. April 2026 · Bioland AT      │  ← labelSmall, text-tertiary
├─────────────────────────────────┤
│ [Volltext Artikel]              │  ← bodyLarge, 1.6 line-height
│                                 │
│ Der Hof Sonnenblick bietet ab   │
│ sofort Rohmilch, Demeter-       │
│ Käse und Weideeier direkt ab    │
│ Hof an...                       │
├─────────────────────────────────┤
│ Verknüpfter Ort                 │  ← titleSmall (wenn location_id)
│ ┌─────────────────────────────┐ │
│ │ 🟢 Hof Sonnenblick · Wien   │ │  ← Kompakte Location-Row
│ │ Demeter · 3,2 km            │ │
│ │              Details →      │ │
│ └─────────────────────────────┘ │
├─────────────────────────────────┤
│ Quelle: Bioland Austria →       │  ← labelSmall, externer Link
└─────────────────────────────────┘
```

**UX-Prinzip:** Artikel-Feeling, klare Hierarchie. Verknüpfte Location als direkter CTA.

**Interaktionen:**
- "Details →" bei Location-Row → Location-Detail-Screen
- "Quelle" Link → In-App Browser oder Safari
- Teilen → Share Sheet (nativer OS-Dialog)
- Zurück → News Feed (State preserved, Scroll-Position)

**Edge Cases:**
- Kein Volltext (nur Zusammenfassung) → "Vollständigen Artikel lesen →" Link zur Quelle
- Keine verknüpfte Location → Sektion ausblenden
- Bild nicht ladbar → Earthy Gradient Placeholder

---

## SCREEN 10 — FAVORITEN

**Ziel:** Persönliche Liste gespeicherter Locations. Schneller Zugriff auf bekannte Betriebe.

**Layout:**
```
┌─────────────────────────────────┐
│ Favoriten               [🗺]    │  ← AppBar + Map-Alle-Anzeigen Button
├─────────────────────────────────┤
│ 3 gespeicherte Orte             │  ← labelMedium, text-secondary
├─────────────────────────────────┤
│ ┌─────────────────────────────┐ │
│ │ 🟢 Hof Muster               │ │  ← Location-Name, titleMedium
│ │ Bio-Bauernhof · 2,3 km      │ │  ← Kategorie + Distanz, bodySmall
│ │ ● Heute geöffnet 09–18 Uhr  │ │  ← Status, success-Farbe
│ │ [Rohmilch][Demeter][Eier]   │ │  ← Produkt-Tags (max 3)
│ │                  [→ Nav]    │ │  ← Quick-Navigation-Button
│ └─────────────────────────────┘ │
│ ┌─────────────────────────────┐ │
│ │ 🟡 Milchautomat Kirchplatz  │ │
│ │ Milchautomat · 0,8 km       │ │
│ │ ● 24h geöffnet              │ │
│ │ [Rohmilch]                  │ │
│ │                  [→ Nav]    │ │
│ └─────────────────────────────┘ │
│ ┌─────────────────────────────┐ │
│ │ 🔴 Imkerei Waldblüte        │ │  ← Rotes Icon = geschlossen
│ │ Imker · 12,4 km             │ │
│ │ ○ Heute geschlossen         │ │
│ │ [Rohhonig][Fermentiert]     │ │
│ │                  [→ Nav]    │ │
│ └─────────────────────────────┘ │
├─────────────────────────────────┤
│ ← Swipe zum Entfernen           │  ← Hint-Text, labelSmall, tertiary
└─────────────────────────────────┘
  [Entdecken] [Karte] [News] [●Favoriten] [Profil]
```

**UX-Prinzip:** Status sofort erkennbar (offen/geschlossen). Quick-Navigation ohne Detailseite öffnen zu müssen.

**Interaktionen:**
- Location-Row tippen → Location-Detail-Screen
- Swipe-Left auf Row → "Entfernen"-Button erscheint (rot, 44px), bestätigen entfernt
- "→ Nav"-Button → direkt externe Navigation starten (Maps Deeplink)
- Map-Icon in AppBar → Karte-Tab mit Favoriten als Filter

**Edge Cases:**
- Leere Liste → Empty State: "Noch keine Favoriten. Tippe ♡ auf einer Location." + CTA "Entdecken"
- Location wurde inzwischen als inaktiv markiert → graue Darstellung + "Ggf. nicht mehr aktiv" Badge
- Offline → alle Favoriten sichtbar (aus Hive-Cache), Statusinfo nicht verfügbar → "Status unbekannt"

---

## SCREEN 11 — PROFIL & EINSTELLUNGEN

**Ziel:** Nutzerkonfiguration, Safety-Infos, App-Transparenz, Mitmachen-Möglichkeiten.

**Layout:**
```
┌─────────────────────────────────┐
│ Einstellungen                   │  ← AppBar, DM Serif Display
├─────────────────────────────────┤
│ MEINE EINSTELLUNGEN             │  ← Section Header, labelSmall, ALL CAPS
│                                 │
│ Standard-Radius        10 km ›  │  ← Disclosure Row
│ Sprache                Deutsch› │
│ Push-Benachrichtigungen  Aus ›  │  ← (V2 Feature, disabled)
├─────────────────────────────────┤
│ SICHERHEIT & HINWEISE           │
│                                 │
│ Rohmilch-Hinweis              › │
│ Wildfleisch-Hinweis           › │
│ Tierblut-Hinweis              › │
│ Colostrum-Hinweis             › │
│                                 │
│ Safety-Hinweise zurücksetzen  › │  ← Setzt "Verstanden"-Status zurück
├─────────────────────────────────┤
│ MITMACHEN                       │
│                                 │
│ Ort melden / vorschlagen      › │
│ Fehler melden                 › │
│ Feedback geben                › │
├─────────────────────────────────┤
│ FÜR BETREIBER                   │
│                                 │
│ Betrieb eintragen / verwalten › │  ← Öffnet Betreiber-Landingpage
├─────────────────────────────────┤
│ ÜBER DIE APP                    │
│                                 │
│ Datenquellen & Methodik       › │
│ Datenschutzerklärung          › │
│ Impressum                     › │
│ Version 1.0.0                   │  ← labelSmall, text-tertiary
└─────────────────────────────────┘
  [Entdecken] [Karte] [News] [Favoriten] [●Profil]
```

**UX-Prinzip:** Standard-iOS/Android Settings-Pattern. Keine Überraschungen, klare Struktur.

**Interaktionen:**
- Radius → Picker (3, 5, 10, 25, 50 km)
- Safety-Hinweise → Screen 12 (Safety Detail)
- "Safety zurücksetzen" → Confirmation Alert → cleared
- "Ort melden" → Screen 16
- "Betrieb eintragen" → In-App Browser mit Betreiber-Landingpage

**Edge Cases:**
- Push deaktiviert (V2) → Row mit disabled-Styling + "Bald verfügbar"-Label

---

## SCREEN 12 — SAFETY INFO DETAIL

**Ziel:** Vollständige, sachliche Information zu einem sensiblen Produkt. Rechtlich korrekte Darstellung.

**Layout (am Beispiel Rohmilch):**
```
┌─────────────────────────────────┐
│ ← Zurück                        │
│ Hinweis zu Rohmilch             │  ← titleLarge, DM Sans 600
├─────────────────────────────────┤
│ ⚠                               │  ← AlertTriangle Icon, 40px, warning-Farbe
│                                 │
│ Was ist Rohmilch?               │  ← titleSmall, DM Sans 600
│ Rohmilch ist nicht pasteurisiert│  ← bodyMedium, 1.6 line-height
│ und enthält alle natürlichen    │
│ Inhaltsstoffe der frischen Milch│
│ unverändert.                    │
├─────────────────────────────────┤
│ Gesundheitliche Hinweise        │  ← titleSmall
│ Rohmilch kann Krankheitserreger │  ← bodyMedium
│ wie Salmonellen, E.coli, EHEC   │
│ und Listerien enthalten.        │
│                                 │
│ Empfehlung: vor dem Verzehr     │
│ abkochen.                       │
│                                 │
│ ⚠ Besonders gefährdet:         │  ← warning-Container Box
│ Kinder unter 5 Jahren,          │
│ Schwangere, ältere Personen     │
│ und Immungeschwächte.           │
├─────────────────────────────────┤
│ Rechtlicher Hintergrund         │  ← titleSmall
│ §17 Tier-LMHV schreibt vor,     │  ← bodyMedium
│ dass an Verkaufsstellen der     │
│ Hinweis "Rohmilch, vor dem      │
│ Verzehr abkochen" auszuhängen   │
│ ist.                            │
├─────────────────────────────────┤
│ Quellen                         │  ← titleSmall
│ Bundesinstitut für              │  ← External Links
│ Risikobewertung (BfR) →         │
│ §17 Tier-LMHV →                 │
└─────────────────────────────────┘
```

**UX-Prinzip:** Sachlich, informierend, nicht alarmistisch. Quellen transparent verlinkt.

**Interaktionen:**
- Quellen-Links → In-App Browser
- Zurück → Profil-Screen

---

## SCREEN 13 — LOCATION DETAIL

**Ziel:** Vollständige Informationen zu einem Betrieb. Entscheidungsgrundlage für den Besuch.

**Layout:**
```
┌─────────────────────────────────┐
│ ← Zurück           [Teilen][♡] │  ← Navigation + Actions
├─────────────────────────────────┤
│ [Header-Foto 220px]             │  ← Earthy Gradient wenn kein Foto
│  [✓ Verifiziert Badge]          │  ← Oben links auf Foto
│  [Bio][Demeter] Badges          │  ← Zertifizierungs-Badges unten links
├─────────────────────────────────┤
│ Hof Muster                      │  ← headlineMedium, DM Serif Display
│ Bio-Bauernhof                   │  ← labelLarge, primary-Farbe
│                                 │
│ ✓ Verifiziert · Mär 2026        │  ← Verification Badge, success
│                                 │
│ ● Heute geöffnet 09:00–18:00    │  ← Status, success / error
│ 2,3 km entfernt                 │  ← DM Mono, text-secondary
├─────────────────────────────────┤
│ ┌─────────────────────────────┐ │
│ │⚠ Rohmilch: vor dem Verzehr │ │  ← Safety-Warning Banner
│ │  abkochen. (§17 Tier-LMHV) │ │     warning-container Hintergrund
│ │              Mehr erfahren →│ │
│ └─────────────────────────────┘ │
├─────────────────────────────────┤
│ Produkte                        │  ← titleSmall
│ [Rohmilch⚠][Demeter-Käse]      │  ← Product Tags
│ [Weideeier][Rohhonig]           │
├─────────────────────────────────┤
│ Über den Betrieb                │  ← titleSmall
│ Familienbetrieb in dritter      │  ← bodyMedium, 3 Zeilen + "Mehr"
│ Generation. Rohmilch täglich... │
│ Mehr lesen ↓                    │
├─────────────────────────────────┤
│ Öffnungszeiten         [▼]      │  ← Collapsible
│ Mo  Geschlossen                 │
│ Di–Fr  09:00–18:00              │
│ Sa  08:00–14:00                 │
│ So  Geschlossen                 │
│ ℹ Milchautomat: 24/7 verfügbar  │
├─────────────────────────────────┤
│ ┌──────────────────────────────┐│
│ │ 📍 Musterstraße 12, 85560   ││  ← Adress-Row
│ │    Ebersberg · Bayern       ││
│ │           In Maps öffnen → ││  ← Öffnet ext. Navigation
│ └──────────────────────────────┘│
├─────────────────────────────────┤
│ [🌐 Website] [📞 Anrufen]       │  ← Action Buttons, 44px min
├─────────────────────────────────┤
│ Besonderheiten                  │  ← titleSmall (wenn vorhanden)
│ Milchautomat 24h, bitte eigene  │
│ Flasche mitbringen (1€ Pfand).  │
├─────────────────────────────────┤
│ Datenqualität                   │  ← titleSmall, text-tertiary
│ Manuell verifiziert · Mär 2026  │  ← labelSmall
│ Letzte Aktualisierung: 15.03.26 │
├─────────────────────────────────┤
│ [🚩 Fehler melden]              │  ← Text-Button, text-tertiary
└─────────────────────────────────┘
  Sticky Bottom Bar:
  ┌────────────────────────────────┐
  │  ♡ Speichern   📍 Navigieren   │
  └────────────────────────────────┘
```

**UX-Prinzip:** Information-Hierarchy Top-Down: Name → Status → Safety → Produkte → Details. Sticky CTA immer erreichbar.

**Interaktionen:**
- ♡ (Favorit) → Toggle mit Heart-Scale-Animation, Toast-Bestätigung
- "In Maps öffnen" → Deep-Link in Apple Maps / Google Maps
- "Website" / "Anrufen" → `url_launcher`
- "Mehr lesen" → Expand Beschreibung, smooth-height-animation
- Öffnungszeiten-Row → Toggle collapse/expand
- "Fehler melden" → Screen 16 (mit vorausgefüllter Location-ID)
- "Mehr erfahren →" beim Safety-Banner → Screen 12

**Edge Cases:**
- Keine Öffnungszeiten: "Öffnungszeiten nicht bekannt. Bitte beim Betreiber anfragen."
- Kein Foto: Earthy Gradient mit Kategorie-Icon zentriert (48px, weiß)
- Betrieb inaktiv (status=inaktiv): Banner oben: "Dieser Betrieb ist möglicherweise nicht mehr aktiv."
- Sehr lange Produktliste: "und 5 weitere" expandable

---

## SCREEN 14 — SUCHE

**Ziel:** Direkter Zugriff auf Locations per Name, Ort oder Produkt.

**Layout (Overlay/Modal):**
```
┌─────────────────────────────────┐
│ ← [🔍 Suchen…          ] [✕]   │  ← Suchfeld, autofokus beim Öffnen
├─────────────────────────────────┤
│ Schnellvorschläge               │  ← labelSmall, text-tertiary
│ [Rohmilch][Hofladen][Demeter]   │
│ [Milchautomat][Wildfleisch]     │
├─────────────────────────────────┤
│ Zuletzt gesucht                 │  ← (wenn vorhanden)
│ ○ "Hof Muster"                  │
│ ○ "Organe München"              │
├─────────────────────────────────┤
│ — — — Ergebnisse — — —          │  ← erscheint ab 2 Zeichen
│                                 │
│ 🟢 Hof Muster · Ebersberg       │  ← Ergebnis-Row
│    Bio-Bauernhof · 2,3 km       │
│                                 │
│ 🟡 Milchautomat Kirchplatz      │
│    Milchautomat · 0,8 km        │
│                                 │
│ 📰 Neuer Hofladen in Schwabing  │  ← News-Ergebnis
│    Neu · München                │
│                                 │
│ Kein passender Ort gefunden?    │  ← Footer
│ Ort vorschlagen →               │
└─────────────────────────────────┘
```

**UX-Prinzip:** Autofokus beim Öffnen. Ergebnisse live ab 2 Zeichen (debounced 300ms). Produkt-Chips als No-Input-Option.

**Interaktionen:**
- Tippen → Autocomplete (debounced 300ms)
- Schnellvorschlag-Chip → Filter in Karte (wie Entdecken-Chips)
- Ergebnis-Row → Location-Detail oder News-Detail
- "Ort vorschlagen →" → Screen 16
- ✕ oder Back-Swipe → schließt Overlay

**Edge Cases:**
- Kein Ergebnis: "Nichts gefunden für '[Suche]'. Kennst du einen Ort?" + Vorschlag-Link
- Nur News-Ergebnisse, keine Locations: sauber getrennte Sektionen
- Offline: "Suche nicht verfügbar — keine Verbindung"

---

## SCREEN 15 — SAFETY MODAL

**Ziel:** Einmaliger Pflichthinweis vor erstem Zugriff auf ein sensibles Produkt.

**Layout (Bottom Sheet):**
```
┌─────────────────────────────────┐
│         ───────                 │  ← Kein Swipe-Dismiss (safety-critical)
├─────────────────────────────────┤
│  [AlertTriangle Icon, 40px]     │  ← warning-Farbe
│                                 │
│  Hinweis zu Rohmilch            │  ← titleLarge, DM Sans 600
│                                 │
│  Rohmilch ist nicht pasteurisiert│  ← bodyMedium, 1.6 line-height
│  und kann Krankheitserreger wie │
│  Salmonellen, E.coli, EHEC und  │
│  Listerien enthalten.           │
│                                 │
│  Empfehlung: vor dem Verzehr    │
│  abkochen.                      │
│                                 │
│  Nicht empfohlen für Kinder     │  ← warning-Container Box
│  unter 5 Jahren, Schwangere,    │
│  ältere Personen und            │
│  Immungeschwächte.              │
│                                 │
│  Quelle: BfR / §17 Tier-LMHV   │  ← labelSmall, text-tertiary
│                                 │
│  ┌────────────────────────────┐ │
│  │       Verstanden           │ │  ← Primary Button, full-width
│  └────────────────────────────┘ │
│  Mehr erfahren (Link)           │  ← → Screen 12 Safety Detail
└─────────────────────────────────┘
  Scrim: rgba(0,0,0,0.45)
  Keine Swipe-Dismiss-Möglichkeit
  Einmalig pro Produkt (SharedPreferences)
```

**UX-Prinzip:** Keine Möglichkeit, den Hinweis ungelesen zu überspringen. Kein X-Button. Sachlich, nicht alarmistisch.

**Interaktionen:**
- "Verstanden" → speichert `safety_confirmed_rohmilch = true` → Modal schließt
- "Mehr erfahren" → Navigation zu Screen 12 (Safety Detail) — Modal bleibt im Stack

**Edge Cases:**
- Nutzer öffnet App nach langer Zeit wieder: Modal erscheint erneut wenn Safety-Version sich geändert hat (`version` Feld in DB)
- Nutzer bestätigt → danach bei jedem Rohmilch-Ergebnis nur noch Inline-Banner (kein Modal mehr)

---

## SCREEN 16 — ORT MELDEN

**Ziel:** Nutzer kann neue Locations vorschlagen oder Fehler an bestehenden Einträgen melden.

**Layout:**
```
┌─────────────────────────────────┐
│ ← Ort melden                   │  ← AppBar
├─────────────────────────────────┤
│ Was möchtest du melden?         │  ← titleMedium
│                                 │
│ ○ Neuen Ort vorschlagen         │  ← Radio-Option
│ ○ Fehler an bestehendem Ort     │
│ ○ Betrieb ist geschlossen       │
│ ○ Sonstiges                     │
├─────────────────────────────────┤
│ [Wenn "Neuer Ort"]              │
│ Name des Betriebs *             │  ← Text-Input
│ ┌─────────────────────────────┐ │
│ │ z.B. Imkerei Waldblüte      │ │
│ └─────────────────────────────┘ │
│                                 │
│ Kategorie                       │  ← Dropdown / Chip-Select
│ [Hofladen▼]                     │
│                                 │
│ Standort auf Karte setzen *     │  ← Mini-Map mit Tap-Pin
│ ┌─────────────────────────────┐ │
│ │ [Karte mit setzbarem Pin]   │ │
│ │ Tippe um Standort zu setzen │ │
│ └─────────────────────────────┘ │
│ Oder PLZ / Ort eingeben:        │
│ ┌─────────────────────────────┐ │
│ │ 83022 Rosenheim             │ │
│ └─────────────────────────────┘ │
│                                 │
│ Produkte (optional)             │  ← Multi-Select Chips
│ [Rohmilch][Honig][Eier]...      │
│                                 │
│ Beschreibung (optional)         │
│ ┌─────────────────────────────┐ │
│ │ Eigene Notiz, max. 500 Z.   │ │  ← Multiline TextArea
│ └─────────────────────────────┘ │
│                                 │
│ Deine E-Mail (optional)         │
│ ┌─────────────────────────────┐ │
│ │ fuer Rückfragen             │ │
│ └─────────────────────────────┘ │
├─────────────────────────────────┤
│ ┌────────────────────────────┐  │
│ │   Meldung einreichen       │  │  ← Primary Button
│ └────────────────────────────┘  │
└─────────────────────────────────┘
```

**UX-Prinzip:** Minimale Pflichtfelder. Progressive Disclosure — nur releante Felder je nach Meldungstyp.

**Interaktionen:**
- Radio-Auswahl → blendet nur relevante Formular-Felder ein
- Karten-Pin → tippen setzt Marker, verschiebbar
- Submit → Supabase INSERT → Toast "Danke! Wir prüfen die Angaben." → zurück zur vorherigen Screen
- "Sheet verlassen" bei ungespeicherten Änderungen → Confirmation Dialog

**Edge Cases:**
- Pflichtfelder leer → Inline-Validierung (shake + error-text unter Feld)
- Standort nicht gesetzt → Fehler bei Submit
- Netzwerkfehler → Retry-Button + Lokales Speichern für späteres Einreichen

---

## SCREEN 17 — LOCATION PREVIEW CARD

**Ziel:** Kompakte Vorschau einer Location nach Tippen auf Marker in der Karte. Entscheidungs-Teaser.

**Layout (Bottom Overlay, 140px Höhe):**
```
┌─────────────────────────────────┐
│                                 │
│  [Map weiterhin interaktiv]     │
│                                 │
├─────────────────────────────────┤ ← slide-up, 250ms ease-decelerate
│ [Foto 72px]  Hof Muster         │ ← titleMedium, DM Sans 600
│              Bio-Bauernhof      │ ← labelMedium, primary-Farbe
│                                 │
│              ● Geöffnet · 2,3km │ ← Status + Distanz, bodySmall
│              [Rohmilch][Demeter]│ ← Produkt-Tags (max 2)
│                                 │
│                  Details →      │ ← CTA, labelMedium, primary
│ ─────────────────────────────── │
│ [♡ Speichern]  [📍 Navigieren]  │ ← Quick Actions
└─────────────────────────────────┘
```

**UX-Prinzip:** Karte bleibt im Hintergrund aktiv und interaktiv. Card schließt automatisch wenn auf andere Map-Fläche getippt.

**Interaktionen:**
- "Details →" oder Card antippen → Location-Detail-Screen
- ♡ → Favorit-Toggle mit Animation
- "Navigieren" → externe Maps-App
- Auf Karte tippen (außerhalb Card) → Card schließt (slide-down 200ms)
- Anderen Marker tippen → Card aktualisiert sich mit neuer Location

**Edge Cases:**
- Sehr langer Name → Ellipsis nach 1 Zeile
- Kein Foto → Earthy Gradient 72×72px

---

## SCREEN 18 — KATEGORIE-ERGEBNISSE

**Ziel:** Gefilterte Listenansicht aller Locations einer Kategorie. Direkte Weiterführung aus Home-Kategorie-Grid.

**Layout:**
```
┌─────────────────────────────────┐
│ ← Milchautomaten         [🗺]   │  ← AppBar: Kategorie-Name + Karten-View
├─────────────────────────────────┤
│ 12 Orte in 25 km Umkreis        │  ← labelMedium, text-secondary
│ [Sortiert: Entfernung ▼]        │  ← Sort-Button
├─────────────────────────────────┤
│ ┌─────────────────────────────┐ │
│ │ 🟡 Milchautomat Kirchplatz  │ │  ← List-Item Card
│ │ 0,8 km · ● 24h geöffnet    │ │
│ │ [Rohmilch]                  │ │
│ └─────────────────────────────┘ │
│ ┌─────────────────────────────┐ │
│ │ 🟡 Automat Hof Sonnenhang   │ │
│ │ 2,1 km · ● Geöffnet         │ │
│ │ [Rohmilch][Bio]             │ │
│ └─────────────────────────────┘ │
│ ...weitere Items                │
├─────────────────────────────────┤
│ Keine weiteren Ergebnisse       │  ← Footer wenn Limit erreicht
│ Radius vergrößern?      50 km > │
└─────────────────────────────────┘
```

**UX-Prinzip:** Fokussierte Listenansicht. Karten-Button oben rechts für visuelle Alternative.

**Interaktionen:**
- List-Item → Location-Detail
- Karten-Icon → Karten-Tab mit vorausgewähltem Kategorie-Filter
- "50 km >" → Radius auf 50km erweitern, Liste aktualisiert

**Edge Cases:**
- 0 Ergebnisse → Empty State mit "Filter anpassen" CTA
- Sehr viele Ergebnisse (50+) → Pagination / "Weitere laden"-Button

---

## SCREEN 19 — LEERER ZUSTAND: KARTE

**Ziel:** Hilfreiche Führung wenn kein Ergebnis in der aktuellen Kartenansicht.

**Layout (Overlay über Karte):**
```
┌─────────────────────────────────┐
│  [Karte im Hintergrund, gegraut]│
│                                 │
│       [Empty-State SVG]         │  ← Karte mit Fragezeichen, earthy
│                                 │
│  Keine Orte in diesem Bereich   │  ← titleMedium, DM Sans 600
│                                 │
│  Versuche die Filter anzupassen │  ← bodyMedium, text-secondary
│  oder vergrößere den Radius.    │
│                                 │
│  ┌───────────────────────────┐  │
│  │   Filter anpassen         │  │  ← Primary Button → Filter Sheet
│  └───────────────────────────┘  │
│                                 │
│  Ort melden                     │  ← Text-Button
└─────────────────────────────────┘
```

**UX-Prinzip:** Karte bleibt sichtbar (nicht versteckt). Klarer Handlungsvorschlag.

---

## SCREEN 20 — OFFLINE-ZUSTAND

**Ziel:** Klare Kommunikation bei fehlender Netzwerkverbindung. Zeigt was trotzdem möglich ist.

**Layout (Banner + angepasster Content):**
```
┌─────────────────────────────────┐
│ ┌─────────────────────────────┐ │
│ │ Keine Verbindung            │ │  ← Offline-Banner (top, persistent)
│ │ Gespeicherte Orte verfügbar │ │     info-Container-Farbe
│ └─────────────────────────────┘ │
├─────────────────────────────────┤
│ [Normal App-Inhalt, wo cached]  │
│                                 │
│ Favoriten: normal sichtbar      │  ← Aus Hive-Cache
│ Karte-Tiles: ggf. leer          │  ← Kein Tile-Cache
│ News: Empty State               │
│ Suche: Empty State              │
├─────────────────────────────────┤
│ (Bei Suche / News Tab)          │
│                                 │
│ [WiFi-Off Icon, 48px]           │
│                                 │
│ Nicht verfügbar                 │
│ Diese Funktion benötigt eine    │
│ Internetverbindung.             │
│                                 │
│ Zur Verbindung prüfen           │  ← Text-Link (öffnet System-Einstellungen)
└─────────────────────────────────┘
```

---

## SCREEN 21 — DATENQUELLEN & METHODIK

**Ziel:** Transparenz über Datenherkunft und Qualitätssicherung. Vertrauensaufbau.

**Layout:**
```
┌─────────────────────────────────┐
│ ← Datenquellen                  │
├─────────────────────────────────┤
│ Wie entstehen unsere Daten?     │  ← titleLarge, DM Serif Display
├─────────────────────────────────┤
│ Manuell verifiziert             │  ← titleSmall + ✓ success
│ Alle Betriebe mit diesem Badge  │  ← bodyMedium
│ wurden von unserem Redaktionsteam│
│ direkt kontaktiert und geprüft. │
├─────────────────────────────────┤
│ OpenStreetMap                   │  ← titleSmall
│ Viele Einträge basieren auf     │  ← bodyMedium
│ OpenStreetMap-Daten, angereichert│
│ mit eigenen Recherchen.         │
├─────────────────────────────────┤
│ Community-Meldungen             │  ← titleSmall
│ Nutzer können neue Orte melden. │  ← bodyMedium
│ Alle Meldungen werden vor der   │
│ Veröffentlichung geprüft.       │
├─────────────────────────────────┤
│ Qualitätskennzeichnung          │  ← titleSmall
│ [✓ Manuell] [○ OSM+] [○ OSM]   │  ← Legende der Trust-Badges
│ [⚠ Veraltet]                    │
├─────────────────────────────────┤
│ Fehler melden                   │  ← titleSmall
│ Falsche oder veraltete Infos    │
│ bitte über "Fehler melden" auf  │
│ der Location-Seite melden.      │
│                                 │
│ OpenStreetMap.org →             │  ← Externer Link
└─────────────────────────────────┘
```

---

## SCREEN 22 — BETREIBER-LANDINGPAGE (V2 HINT)

**Ziel:** Betreiber auf Möglichkeit hinweisen, ihren Betrieb einzutragen / zu verwalten.

**Layout (In-App WebView oder Native Screen):**
```
┌─────────────────────────────────┐
│ ← Für Betreiber                 │
├─────────────────────────────────┤
│ Dein Betrieb auf               │
│ Primal Location                │  ← DM Serif Display, 32px
│                                 │
│ Mach deinen Hof, deine Imkerei │  ← bodyLarge
│ oder deinen Direktverkauf       │
│ für tausende Suchende sichtbar. │
├─────────────────────────────────┤
│ ✓ Kostenloser Basis-Eintrag     │  ← Feature-Liste
│ ✓ Verifizierungs-Badge          │
│ ✓ Direkter Kundenkontakt        │
│ ✓ News & Updates pushen (V2)    │
├─────────────────────────────────┤
│ ┌────────────────────────────┐  │
│ │  Jetzt Betrieb eintragen   │  │  ← Primary Button
│ └────────────────────────────┘  │
│                                 │
│ Bereits eingetragen?            │
│ Eintrag bearbeiten →            │  ← Text-Link
│                                 │
│ Fragen? kontakt@primal-        │
│ location.app                    │  ← Mailto-Link
└─────────────────────────────────┘
```

---

## ZUSAMMENFASSUNG: SCREEN-MATRIX

| Screen | Typ | Navigation | Deep-Link | Offline |
|--------|-----|-----------|-----------|---------|
| 01 Splash | Launch | Auto | — | Teilweise |
| 02 Onboarding 1 | Full | Push | — | Ja |
| 03 Onboarding 2 | Full | Push | — | Ja |
| 04 Onboarding 3 | Full | Push | — | Ja |
| 05 Entdecken | Tab | TabBar | `/discover` | Teilweise |
| 06 Karte | Tab | TabBar | `/map` | Teilweise |
| 07 Filter Sheet | Sheet | Modal | — | Ja |
| 08 News Feed | Tab | TabBar | `/news` | Nein |
| 09 News Detail | Push | NavStack | `/news/:id` | Nein |
| 10 Favoriten | Tab | TabBar | `/favorites` | Ja |
| 11 Profil | Tab | TabBar | `/profile` | Ja |
| 12 Safety Detail | Push | NavStack | — | Ja |
| 13 Location Detail | Push | NavStack | `/location/:id` | Teilweise |
| 14 Suche | Overlay | Modal | — | Nein |
| 15 Safety Modal | Sheet | Modal | — | Ja |
| 16 Ort melden | Push | NavStack | `/report` | Nein |
| 17 Location Preview | Overlay | Map-Overlay | — | Teilweise |
| 18 Kategorie-Liste | Push | NavStack | `/category/:id` | Nein |
| 19 Empty State Karte | State | Embedded | — | Ja |
| 20 Offline-State | State | Embedded | — | Ja |
| 21 Datenquellen | Push | NavStack | — | Ja |
| 22 Betreiber (V2) | Push/Web | NavStack | — | Nein |

---

*Primal Location Phase 7 — Abgeschlossen April 2026*
