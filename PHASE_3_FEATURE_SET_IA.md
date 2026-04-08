# PRIMAL LOCATION — Phase 3: Feature Set & Informationsarchitektur
## Stand: April 2026

---

## 1. FEATURE-PRIORISIERUNG (MoSCoW)

### MUST HAVE — MVP

| Feature | Begründung |
|---------|-----------|
| Kartenansicht mit Locations | Kern-Use-Case: räumliche Entdeckung |
| Listenansicht sortiert nach Entfernung | Alternative zur Karte, schneller Scan |
| Standortbestimmung (GPS) | Voraussetzung für Nearby-Search |
| Produktfilter (Rohmilch, Organe, Wildfleisch etc.) | Hauptdifferenzierungsmerkmal |
| Kategorie-Filter | Hofladen, Milchautomat, Metzger etc. |
| Zertifizierungs-Filter (Bio, Demeter) | Kernbedürfnis Zielgruppe |
| Radius-Filter | 5 / 10 / 25 / 50 km |
| Location-Detailseite | Vollständige Infos zu einem Betrieb |
| Öffnungszeiten-Anzeige | "Jetzt geöffnet"-Filter |
| Distanzanzeige | Wie weit ist es? |
| Safety-Warning bei Rohmilch | Gesetzlich + gesellschaftlich Pflicht |
| Safety-Warning bei Wildfleisch | Trichinen-Hinweis |
| Safety-Warning bei Blut | Rechtlicher Hinweis |
| News-Feed (kuratiert) | Retention-Anker #1 |
| Favoriten speichern | Retention-Anker #2 |
| Suche nach Name / Ort / Produkt | Direkter Einstieg |
| Onboarding (3 Screens) | Standortfreigabe + App erklären |
| Offline-Fallback bei fehlender Verbindung | Grundlegende Robustheit |

### SHOULD HAVE — MVP-Erweiterung (V1.1)

| Feature | Begründung |
|---------|-----------|
| "Jetzt geöffnet"-Badge auf Karte | Sofortiger visueller Kontext |
| Verifizierungs-Badge auf Locations | Vertrauen stärken |
| Betreiber-Kontakt (Website / Tel / Maps-Link) | Conversion vom Discovery zur Aktion |
| Produktliste auf Detailseite | Was genau bietet dieser Hof? |
| Quellenvertrauensscore (visuell) | Transparenz über Datenqualität |
| Teilen-Funktion (Location teilen) | Viraler Kanal |
| Ort melden (Quickform) | Community-Erweiterung vorbereiten |
| Saisonale Verfügbarkeitshinweise | Kontext bei saisonalen Produkten |
| Filterchips persistent (Session) | UX-Komfort |
| Letzte Verifikation anzeigen | Vertrauen in Aktualität |

### COULD HAVE — V2

| Feature | Begründung |
|---------|-----------|
| Push-Notifications (personalisiert) | Retention-Anker #3 |
| Betreiber-Dashboard (Self-Service) | Wachstum-Kanal |
| Multidimensionale Bewertungen | Qualitätswahrnehmung |
| Saison-Kalender | Kontext + Wiederkehr |
| Offline gespeicherte Favoriten-Locations | Praktisch auf dem Feld |
| Detaillierte Betreiber-Profile mit Story | Differenzierung + Vertrauen |
| Filterkombinationen speichern | Power-User-Feature |
| Erweiterte Sortierung (Bewertung, Neu) | Discovery-Qualität |
| Produktalarm ("Benachrichtige wenn Rohmilch in 10km") | Engagement-Spitze |

### WON'T HAVE — V1

| Feature | Begründung |
|---------|-----------|
| Direktkauf / E-Commerce | Zu komplex, anderes Produkt |
| Routenplanung (Turn-by-Turn) | Maps-Deeplink reicht |
| Social Feed / Community Forum | Moderation zu aufwendig |
| Rezepte | Out of Scope (Waldfleisch macht das) |
| Tierhaltungs-Bewertungen | Zu subjektiv, rechtlich heikel |
| Preisvergleich | Daten nicht verfügbar |
| Lieferung / Abholung buchen | E-Commerce, nicht MVP |

---

## 2. INFORMATIONSARCHITEKTUR

### Hauptnavigation (Bottom Tab Bar — 5 Tabs)

```
[ Entdecken ] [ Karte ] [ News ] [ Favoriten ] [ Profil ]
```

---

### Tab 1 — ENTDECKEN (Home)

**Zweck:** Erster Eindruck, schneller Einstieg, Discovery ohne klares Ziel

**Inhalt:**
- Standort-Banner ("Du bist in München · 23 Orte in der Nähe")
- Schnellfilter-Chips horizontal scrollbar:
  `Rohmilch · Wildfleisch · Organe · Bio-Hof · Demeter · Milchautomat · Jetzt geöffnet`
- Sektion: "In deiner Nähe" → horizontale Location-Cards (3–5)
- Sektion: "Neu hinzugefügt" → neu verifizierte Locations
- Sektion: "Saisonal jetzt verfügbar" → kontextuelle Produkte (z.B. Herbst: Wildfleisch-Saison)
- Sektion: "Letzte News" → 2–3 News-Previews
- Sektion: "Alle Kategorien" → Grid mit Kategorie-Icons

**UX-Prinzip:** Kein leerer Bildschirm. Immer Inhalt sichtbar, auch ohne aktive Suche.

---

### Tab 2 — KARTE

**Zweck:** Räumliche Entdeckung, Überblick im Umkreis

**Inhalt:**
- Vollbild-Karte (Custom Style, erdtöne, reduziert)
- Custom Map Markers je nach Kategorie:
  - Milchautomat: Tropfen-Icon
  - Hofladen: Haus-Icon
  - Metzger/Direktvermarkter: Fleisch-Icon
  - Fischerei: Fisch-Icon
  - Markt: Markt-Icon
  - Imker: Bienen-Icon
- Marker-Cluster bei hoher Zoom-Out-Stufe
- Filter-Button oben rechts → öffnet Filter-Sheet (Bottom Sheet)
- Standort-Button (zentriert auf GPS-Position)
- "Aktuellen Bereich suchen"-Button beim Karte verschieben
- Location-Card als Preview unten wenn Marker angetippt
- Snap-to-Location beim Tippen auf Marker

**Filter-Sheet (Bottom Sheet):**
- Produkte (Multi-Select Chips): Rohmilch, Wildfleisch, Organe, Fisch, Käse, Eier, Honig, Knochen, Fermentiertes, Colostrum, Blut
- Kategorie (Multi-Select): Bio-Bauernhof, Demeter-Hof, Hofladen, Milchautomat, Metzger, Fischerei, Markt
- Zertifizierung: Bio, Demeter, Naturland, Bioland, Keine
- Radius: 5 / 10 / 25 / 50 km / Bundesland
- Status: Jetzt geöffnet (Toggle)
- Verifiziert: Nur verifizierte Einträge (Toggle)
- "Filter anwenden"-Button + "Zurücksetzen"

---

### Tab 3 — NEWS

**Zweck:** Retention-Anker, Aktualität, Kontext für Discovery

**Inhalt:**
- Hero-News (große Card oben)
- News-Feed (chronologisch, mit Geo-Relevanz zuerst)
- News-Kategorien als Filter-Chips:
  `Alle · Neu eröffnet · Sortiment · Saisonal · Regional · Regulatory`
- Jede News-Card enthält:
  - Headline (max. 80 Zeichen)
  - Kurzbeschreibung (max. 2 Zeilen)
  - Region-Tag ("München", "Wien", "DACH")
  - Datum
  - Optional: Verlinkung zu Location-Profil
  - Optional: Verlinkung zu externer Quelle
- Leerer State: "Keine News für deine Region — Standort aktualisieren"

**News-Typen:**
- `NEU` — Neuer Betrieb / neue Location
- `SORTIMENT` — Betrieb hat neues Produkt
- `SAISON` — Saisonales Produkt jetzt verfügbar
- `REGIONAL` — Regionaler Kontext (Markt, Event)
- `INFO` — Allgemeine Information (Rechtslage, Zertifizierungen)
- `BETREIBER` — Direkte Meldung vom Betreiber (V2)

---

### Tab 4 — FAVORITEN

**Zweck:** Persönliche Liste, schneller Zugriff auf bekannte Betriebe

**Inhalt:**
- Liste gespeicherter Locations
- Jede Favoriten-Card zeigt:
  - Name, Kategorie, Distanz
  - Status: Heute geöffnet / Geschlossen / Unbekannt
  - Letzte Änderung
  - Quick-Action: Navigation starten
- Sortierung: Entfernung / Alphabetisch / Zuletzt besucht (V2)
- Leerer State: "Noch keine Favoriten — tippe ♡ auf einer Location"
- Swipe-to-Delete

---

### Tab 5 — PROFIL

**Zweck:** Einstellungen, Personalisierung, Safety-Info, App-Transparenz

**Sektionen:**
- **Meine Einstellungen**
  - Standard-Radius (5 / 10 / 25 / 50 km)
  - Push-Benachrichtigungen (V2)
  - Sprache (DE / EN / FR / IT — für CH)
- **Safety & Hinweise**
  - Rohmilch-Hinweis lesen
  - Wildfleisch-Hinweis lesen
  - Blut / Rohfleisch-Hinweis lesen
  - "Safety anzeigen zurücksetzen" (Reset aller bestätigten Warnings)
- **Über die App**
  - Datenquellen & Methodik
  - Impressum / Datenschutz
  - Changelog / Versionshinweis
- **Mitmachen**
  - Ort melden
  - Fehler melden
  - Feedback geben
- **Für Betreiber** → Link zu Betreiber-Landingpage / Betreiber-Login (V2)

---

## 3. SECONDARY SCREENS

### Location-Detailseite

**Trigger:** Tippen auf Map-Marker oder Listenitem

**Inhalt (von oben nach unten):**
1. **Header-Foto** (wenn vorhanden, sonst Kategorie-Placeholder mit Earthy-Gradient)
2. **Name + Kategorie-Badge** (z.B. "Hof Muster · Bio-Bauernhof")
3. **Status-Zeile:** Heute geöffnet 08:00–18:00 · 2,3 km entfernt
4. **Verifizierungs-Badge** (wenn verifiziert: "Verifiziert · zuletzt geprüft März 2026")
5. **Zertifizierungs-Badges:** Bio · Demeter · Naturland
6. **Produktliste** (Tags): `Rohmilch · Käse · Eier · Rohhonig · Fermentiertes`
7. **Safety-Warning** (wenn relevante Produkte): Inline-Banner "⚠️ Rohmilch: vor dem Verzehr abkochen"
8. **Kurzbeschreibung** (max. 3 Zeilen, erweiterbar)
9. **Öffnungszeiten** (collapsible Table)
10. **Adresse + Maps-Button** ("In Maps öffnen")
11. **Kontakt-Buttons:** Website · Telefon · E-Mail
12. **Saisonale Hinweise** (wenn vorhanden): "Wildfleisch verfügbar: Oktober–Januar"
13. **Besonderheiten** (Freitext): "Milchautomat 24/7, Münzautomat, bitte eigene Flasche mitbringen"
14. **Quellenvertrauensscore-Anzeige** (diskret): "Datenqualität: Verifiziert"
15. **Letzte Aktualisierung**
16. **Aktionsleiste (Bottom):** [♡ Favorit] [Teilen] [Melden]

---

### Suche (Modal / Overlay)

**Trigger:** Tippen auf Suchfeld (oben in Entdecken oder Karte)

**Inhalt:**
- Suchfeld mit Autocomplete
- Suchkategorien: Produkte / Orte / Betriebe
- Aktuelle Suchen (Session)
- Schnellvorschläge: "Rohmilch · Hofladen · Milchautomat · Demeter"
- Ergebnisliste: Locations + News + Regionen
- Leerer State: "Nichts gefunden — Ort melden?"

**Suchlogik:**
- Produkt-Suche: "Rohmilch" → Safety-Modal → gefilterte Karte/Liste
- Ort-Suche: "München" → Karte zentriert auf München + lokale Ergebnisse
- Name-Suche: "Hof Muster" → direkt zur Detailseite

---

### Safety-Modal

**Trigger:** Wenn Nutzer nach sensiblem Produkt sucht oder filtert (Rohmilch, Blut, Wildfleisch)

**Inhalt:**
- Icon (kein Warnsymbol, eher Info-Symbol)
- Produkt-spezifischer Text (sachlich, neutral)
- Quellen-Verweis (BfR, Tier-LMHV)
- "Verstanden"-Button → Modal schließt, wird nicht nochmal angezeigt bis Reset
- Kleiner Link: "Mehr erfahren" → Safety-Detailseite im Profil-Tab

**Texte:**

*Rohmilch:*
> Rohmilch ist nicht pasteurisiert und kann Keime (Salmonellen, E.coli, EHEC) enthalten. Empfehlung: vor dem Verzehr abkochen. Nicht empfohlen für Kinder unter 5 Jahren, Schwangere, ältere Personen und Immungeschwächte. (Quelle: BfR / §17 Tier-LMHV)

*Wildfleisch:*
> Wildfleisch von Wildschweinen muss auf Trichinen untersucht sein. Achte bei Direktkauf auf die Veterinärbescheinigung des Anbieters. (Quelle: §1 Tier-LMHV / Jagdrecht)

*Blut:*
> Tierblut als Lebensmittel ist regional unterschiedlich geregelt. Bitte informiere dich über die geltende Rechtslage in deinem Land vor dem Kauf.

---

### Onboarding (3 Screens)

**Screen 1 — Willkommen**
- Headline: "Echte Lebensmittel. In deiner Nähe."
- Subline: "Primal Location zeigt dir Hofläden, Milchautomaten, Direktvermarkter und mehr."
- Bild: Stimmungsvolle Illustration (Karte mit Punkten, earthy)
- CTA: "Los geht's"

**Screen 2 — Standort**
- Headline: "Darf Primal Location deinen Standort nutzen?"
- Subline: "Nur um Orte in deiner Nähe zu zeigen. Nie im Hintergrund, nie gespeichert."
- Vertrauens-Signal: Datenschutz-Verweis
- CTA: "Standort freigeben" / "Später"

**Screen 3 — Produkte (optional, skipbar)**
- Headline: "Was suchst du?"
- Chips: Rohmilch · Wildfleisch · Organe · Bio · Demeter · Honig · Fisch · Käse · Eier
- Subline: "Du kannst das jederzeit ändern."
- CTA: "Speichern & starten" / "Überspringen"

---

### Leer-Zustände (Empty States)

| Kontext | Text | Aktion |
|---------|------|--------|
| Karte ohne Ergebnisse | "Keine Orte mit diesen Filtern in diesem Bereich." | "Filter anpassen" |
| Favoriten leer | "Noch keine Favoriten gespeichert." | "Jetzt entdecken" |
| News leer | "Keine aktuellen News für deine Region." | "Standort aktualisieren" |
| Suche ohne Treffer | "Nichts gefunden — kennst du einen Ort?" | "Ort melden" |
| Offline | "Keine Verbindung. Gespeicherte Orte sind offline verfügbar." | "Favoriten anzeigen" |

---

### Error States

| Fehler | Anzeige |
|--------|---------|
| Standort nicht freigegeben | "Standort nicht verfügbar — bitte Standortfreigabe aktivieren" + Einstellungen-Link |
| API-Fehler / Timeout | "Daten konnten nicht geladen werden. Erneut versuchen." |
| Kein GPS-Signal | "Standort wird ermittelt…" → Fallback auf letzten bekannten Ort |
| Veraltete Location-Daten | "Diese Info wurde seit 6+ Monaten nicht aktualisiert. Bitte mit Betreiber prüfen." |

---

## 4. NAVIGATION FLOWS

### Flow A: Rohmilch in der Nähe finden

```
App öffnen
→ Entdecken-Tab (Home)
→ Chip "Rohmilch" antippen
→ Safety-Modal erscheint (einmalig)
→ "Verstanden" tippen
→ Kartenansicht öffnet sich mit Rohmilch-gefilterten Locations
→ Marker antippen
→ Location-Karte Preview erscheint unten
→ "Details" tippen
→ Detailseite (mit Safety-Badge, Öffnungszeiten, Distanz, Maps-Button)
→ "In Maps öffnen" → externe Navigation
```

### Flow B: Neue Locations entdecken

```
App öffnen
→ Karte-Tab
→ Karte in Region schieben
→ "Diesen Bereich suchen" antippen
→ Locations in neuem Bereich laden
→ Filter setzen (Demeter + Hofladen)
→ Gefilterte Karte
→ Location antippen → Detailseite
→ Favorit setzen ♡
```

### Flow C: News-getriebene Entdeckung

```
News-Tab
→ "Neuer Hofladen in Wien-Ottakring eröffnet"
→ News-Artikel lesen
→ "Zur Location" tippen
→ Detailseite
→ Favorit setzen ♡
```

### Flow D: Ort melden

```
Profil-Tab → "Ort melden"
ODER
Suche → kein Treffer → "Ort melden"
→ Formular:
  - Name (Pflicht)
  - Adresse / Standort auf Karte setzen (Pflicht)
  - Kategorie auswählen
  - Produkte auswählen (optional)
  - Website / Kontakt (optional)
  - Foto (optional)
→ "Einreichen"
→ Bestätigung: "Danke! Wir prüfen die Angaben."
→ Moderation-Queue (intern)
```

---

## 5. INFORMATIONSARCHITEKTUR — VOLLSTÄNDIGE SITEMAP

```
PRIMAL LOCATION
│
├── ONBOARDING (einmalig)
│   ├── Screen 1: Willkommen
│   ├── Screen 2: Standortfreigabe
│   └── Screen 3: Produktpräferenzen (skipbar)
│
├── TAB 1: ENTDECKEN
│   ├── Standort-Banner
│   ├── Schnellfilter-Chips
│   ├── Sektion: In deiner Nähe
│   ├── Sektion: Neu hinzugefügt
│   ├── Sektion: Saisonal
│   ├── Sektion: Letzte News
│   └── Sektion: Alle Kategorien
│       └── → Kategorie-Filter-Ergebnisse
│
├── TAB 2: KARTE
│   ├── Vollbild-Karte
│   ├── Custom Map Markers
│   ├── Filter-Sheet (Bottom Sheet)
│   │   ├── Produkt-Filter
│   │   ├── Kategorie-Filter
│   │   ├── Zertifizierungs-Filter
│   │   ├── Radius-Filter
│   │   └── Status-Toggle
│   └── Location-Preview-Card (beim Antippen)
│       └── → Location-Detailseite
│
├── TAB 3: NEWS
│   ├── Hero-News
│   ├── Kategorie-Filter-Chips
│   ├── News-Feed
│   └── News-Detailseite
│       └── → Location-Deeplink (optional)
│
├── TAB 4: FAVORITEN
│   ├── Favoriten-Liste
│   └── → Location-Detailseite
│
├── TAB 5: PROFIL
│   ├── Einstellungen
│   │   ├── Standard-Radius
│   │   ├── Push-Benachrichtigungen (V2)
│   │   └── Sprache
│   ├── Safety & Hinweise
│   │   ├── Rohmilch-Info
│   │   ├── Wildfleisch-Info
│   │   └── Blut / Rohfleisch-Info
│   ├── Über die App
│   │   ├── Datenquellen & Methodik
│   │   ├── Impressum
│   │   ├── Datenschutzerklärung
│   │   └── Changelog
│   └── Mitmachen
│       ├── Ort melden → Formular
│       ├── Fehler melden
│       └── Feedback geben
│
├── LOCATION-DETAILSEITE (Modal / Push)
│   ├── Header-Foto
│   ├── Name + Kategorie
│   ├── Status + Distanz
│   ├── Verifizierungs-Badge
│   ├── Zertifizierungs-Badges
│   ├── Produktliste
│   ├── Safety-Warning (inline)
│   ├── Beschreibung
│   ├── Öffnungszeiten
│   ├── Adresse + Maps-Button
│   ├── Kontakt-Buttons
│   ├── Saisonale Hinweise
│   ├── Besonderheiten
│   ├── Datenqualität
│   └── Aktionsleiste: [Favorit · Teilen · Melden]
│
├── SUCHE (Overlay)
│   ├── Suchfeld + Autocomplete
│   ├── Schnellvorschläge
│   ├── Ergebnisliste
│   └── Leerer State → Ort melden
│
└── SAFETY-MODAL (Overlay, einmalig pro Produkt)
    ├── Rohmilch-Warning
    ├── Wildfleisch-Warning
    └── Blut-Warning
```

---

## 6. FEATURE-KOMPLEXITÄT & AUFWAND (MVP-Einschätzung)

| Feature | Komplexität | Abhängigkeiten |
|---------|------------|----------------|
| Kartenansicht (Flutter + flutter_map) | Mittel | Supabase PostGIS, Tile Server |
| Geo-Filter (Radius) | Niedrig | PostGIS ST_DWithin |
| Produkt-Filter (Multi-Select) | Niedrig | DB-Abfrage mit Array-Overlap |
| Location-Detailseite | Niedrig | Datenmodell |
| Safety-Modal (einmalig) | Niedrig | SharedPreferences |
| News-Feed (RSS-Ingestion) | Mittel | RSS-Parser, Geo-Tagging |
| Favoriten (lokal) | Niedrig | SharedPreferences / Hive |
| Suche mit Autocomplete | Mittel | PostgreSQL tsvector + pg_trgm |
| Onboarding | Niedrig | — |
| Standortbestimmung | Niedrig | geolocator Package |
| "Ort melden"-Formular | Niedrig | Supabase Insert + Moderation-Flag |

**MVP-Gesamt-Schätzung:** 8–12 Wochen Entwicklungszeit (1 Flutter-Entwickler, halbzeitiger Backend-Entwickler)

---

## 7. TECHNISCHE ABHÄNGIGKEITEN (Überblick, Details in Phase 5)

| Bereich | Technologie |
|---------|------------|
| Frontend | Flutter (Dart) |
| Karte | flutter_map + OpenStreetMap Tiles (oder Mapbox) |
| Marker-Clustering | flutter_map_marker_cluster |
| Backend | Supabase (PostgreSQL + PostGIS) |
| Auth | Supabase Auth (anonym für V1, Email für V2 Betreiber) |
| Standort | geolocator (Flutter Package) |
| Lokaler Storage | shared_preferences + hive (Favoriten) |
| News-Ingestion | Cron-Job → RSS → Supabase |
| State Management | Riverpod |
| Navigation | GoRouter |

---

*Primal Location Phase 3 — Abgeschlossen April 2026*
