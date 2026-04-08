# PRIMAL LOCATION — Phase 6: Datenmodell
## Stand: April 2026

---

## ÜBERBLICK — ENTITÄTEN & BEZIEHUNGEN

```
┌─────────────────────────────────────────────────────────────────────┐
│                         ENTITY RELATIONSHIP                          │
│                                                                       │
│  Chain/Brand ──┐                                                      │
│                │                                                      │
│  Location ◄────┴──── ProductAvailability ────► ProductCategory       │
│     │                                                                  │
│     ├──── OpeningHours                                                 │
│     ├──── MediaAsset                                                   │
│     ├──── VerificationSource                                           │
│     ├──── SafetyWarning (über Produkt-Flags)                          │
│     ├──── ReviewSummary (V2)                                          │
│     ├──── NewsItem (optional Bezug)                                   │
│     └──── SuggestedEdit (UGC-Meldungen)                              │
│                                                                        │
│  User (V2) ────► UserFavorite ────► Location                         │
│             └──► UserAlert   ────► Tag / ProductCategory             │
│                                                                        │
│  Tag ◄──────────── Location (M:N via location_tags)                  │
│                                                                        │
│  NewsItem ──────── Location (optional FK)                            │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 1. ENTITÄT: Location

**Zweck:** Kernentität der App. Repräsentiert einen physischen Ort, an dem natürliche Lebensmittel direkt verkauft werden.

### Felder

| Feld | Typ | Pflicht | Beschreibung |
|------|-----|---------|-------------|
| `id` | UUID | ✓ | Primary Key |
| `slug` | TEXT UNIQUE | ✓ | URL-sicherer Bezeichner (z.B. `hof-muster-muenchen`) |
| `name` | TEXT | ✓ | Vollständiger Name des Betriebs |
| `kategorie` | ENUM | ✓ | Hauptkategorie (siehe unten) |
| `unterkategorien` | TEXT[] | — | Optionale Unter-Tags (z.B. `["käserei", "imkerei"]`) |
| `chain_id` | UUID FK | — | Verknüpfung zu Chain/Brand (z.B. "Alnatura") |
| `adresse_strasse` | TEXT | — | Straße + Hausnummer |
| `adresse_ort` | TEXT | ✓ | Stadt / Ort |
| `adresse_plz` | TEXT | — | Postleitzahl |
| `bundesland` | TEXT | — | Bundesland / Kanton / Bundesland AT |
| `land` | ENUM | ✓ | `DE` / `AT` / `CH` |
| `geo` | GEOGRAPHY(Point,4326) | ✓ | WGS84 Koordinaten |
| `telefon` | TEXT | — | Telefonnummer (formatiert) |
| `website` | TEXT | — | URL |
| `email` | TEXT | — | Kontakt-E-Mail |
| `oeffnungszeiten` | JSONB | — | OSM-kompatibles Format |
| `preisniveau` | SMALLINT (1–3) | — | 1=€, 2=€€, 3=€€€ |
| `hat_rohmilch` | BOOLEAN | ✓ | Rohmilch verfügbar |
| `hat_rohmilch_automat` | BOOLEAN | ✓ | Automat vorhanden |
| `hat_wildfleisch` | BOOLEAN | ✓ | Wildfleisch verfügbar |
| `hat_organe` | BOOLEAN | ✓ | Innereien / Organe |
| `hat_blut` | BOOLEAN | ✓ | Tierblut als Lebensmittel |
| `hat_colostrum` | BOOLEAN | ✓ | Colostrum / Erstmilch |
| `hat_fisch` | BOOLEAN | ✓ | Fisch / Meeresfrüchte |
| `hat_kaese` | BOOLEAN | ✓ | Käse (inkl. Rohmilchkäse) |
| `hat_fleisch` | BOOLEAN | ✓ | Fleisch allgemein |
| `hat_eier` | BOOLEAN | ✓ | Eier (inkl. Frei-/Weidehaltung) |
| `hat_honig_roh` | BOOLEAN | ✓ | Rohhonig / Imkereiprodukte |
| `hat_fermentiertes` | BOOLEAN | ✓ | Kefir, Sauerkraut, Kombucha etc. |
| `hat_knochen` | BOOLEAN | ✓ | Knochen / Bone Broth |
| `hat_gemuese_obst` | BOOLEAN | ✓ | Obst & Gemüse direkt vom Feld |
| `zertifizierungen` | ENUM[] | — | `bio`, `demeter`, `naturland`, `bioland`, `biokreis`, `keine` |
| `kurzbeschreibung` | TEXT (max 500) | — | Redaktioneller Text |
| `besonderheiten` | TEXT | — | Freitext (z.B. "Automat 24/7, bitte eigene Flasche") |
| `saisonale_hinweise` | JSONB | — | Saisonale Verfügbarkeit |
| `trust_level` | ENUM | ✓ | Datenqualitätsstufe |
| `quellenvertrauensscore` | NUMERIC(3,2) | ✓ | 0.0–1.0 (berechnet) |
| `letzte_verifikation` | TIMESTAMPTZ | — | Wann zuletzt manuell geprüft |
| `osm_id` | TEXT | — | OpenStreetMap Node/Way ID |
| `google_place_id` | TEXT | — | Google Places ID (für Foto-Enrichment) |
| `newsbezug` | BOOLEAN | — | Hat aktuelle News |
| `search_vector` | TSVECTOR | — | Auto-generiert für Volltextsuche |
| `status` | ENUM | ✓ | `aktiv`, `inaktiv`, `ungeprueft`, `gemeldet` |
| `erstellt_am` | TIMESTAMPTZ | ✓ | Auto |
| `aktualisiert_am` | TIMESTAMPTZ | ✓ | Auto |

### Kategorie-Enum

```
bio_bauernhof          → Biologisch wirtschaftender Bauernhof mit Direktverkauf
demeter_hof            → Biodynamisch nach Demeter-Richtlinien
hofladen               → Hofladen (nicht zwingend Bio)
milchautomat           → Standalone Milchautomat / Milchtankstelle
fischerei              → Fischereien, Fischgeschäfte mit Direktverkauf
wildfleisch_anbieter   → Jäger, Wildhandel, Wildfleisch-Direktvermarkter
biomarkt_naturkost     → Bio-Supermarkt, Naturkostladen (kein Direktvermarkter)
wochen_markt           → Wochenmarkt, Bauernmarkt, Regionalmarkt
direktvermarkter_sonst → Sonstige Direktvermarkter (Imker, Gärtnerei etc.)
metzger                → Metzgerei mit besonderem Sortiment (Organe, Weide)
imker                  → Imkerei mit Direktverkauf
```

### Trust-Level-Enum

```
manuell_verifiziert   → Score: 1.0  → Redaktionell geprüft, Betreiber kontaktiert
osm_enriched          → Score: 0.8  → OSM-Basis + eigene Ergänzungen
osm_only              → Score: 0.6  → Nur OSM-Daten, nicht ergänzt
ugc_moderiert         → Score: 0.5  → Community-Eintrag, moderiert
ugc_unmoderiert       → Score: 0.3  → Community-Eintrag, noch nicht geprüft
```

### Beziehungen
- 1:N → `OpeningHours` (normalisiert, optional; alternativ JSONB inline)
- 1:N → `MediaAsset`
- 1:N → `VerificationSource`
- 1:1 → `ReviewSummary` (V2)
- N:1 → `Chain` (optional)
- 1:N → `SuggestedEdit`
- N:M → `Tag` (via `location_tags`)
- 1:N → `NewsItem` (optional FK)

### Beispieldaten

```json
{
  "id": "a1b2c3d4-...",
  "slug": "hof-muster-ebersberg",
  "name": "Hof Muster",
  "kategorie": "bio_bauernhof",
  "adresse_ort": "Ebersberg",
  "adresse_plz": "85560",
  "bundesland": "Bayern",
  "land": "DE",
  "geo": { "type": "Point", "coordinates": [11.9689, 48.0771] },
  "telefon": "+49 8092 12345",
  "website": "https://hof-muster.de",
  "oeffnungszeiten": {
    "Mo": null,
    "Di": "09:00-18:00",
    "Mi": "09:00-18:00",
    "Do": "09:00-18:00",
    "Fr": "09:00-18:00",
    "Sa": "08:00-14:00",
    "So": null,
    "automat_24h": true
  },
  "preisniveau": 2,
  "hat_rohmilch": true,
  "hat_rohmilch_automat": true,
  "hat_eier": true,
  "hat_kaese": true,
  "hat_honig_roh": false,
  "hat_wildfleisch": false,
  "hat_organe": false,
  "hat_fleisch": true,
  "zertifizierungen": ["bio", "demeter"],
  "kurzbeschreibung": "Familienbetrieb in dritter Generation. Rohmilch täglich frisch im 24h-Automaten.",
  "besonderheiten": "Milchautomat 24/7 verfügbar. Bitte eigene Flasche oder 1€ Flaschenpfand.",
  "saisonale_hinweise": {
    "fruehling": "Frühjahrsmilch ab April besonders cremig",
    "herbst": null,
    "winter": "Reduzierte Mengen November–Februar"
  },
  "trust_level": "manuell_verifiziert",
  "quellenvertrauensscore": 1.0,
  "letzte_verifikation": "2026-03-15T10:00:00Z",
  "status": "aktiv"
}
```

---

## 2. ENTITÄT: OpeningHours

**Zweck:** Normalisierte Öffnungszeiten pro Wochentag (Alternative zu JSONB in Location, für komplexe Fälle).

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `location_id` | UUID FK | Verknüpfte Location |
| `wochentag` | SMALLINT | 1=Mo, 2=Di, … 7=So |
| `oeffnet` | TIME | z.B. `08:00` |
| `schliesst` | TIME | z.B. `18:00` |
| `geschlossen` | BOOLEAN | Explizit geschlossen |
| `notiz` | TEXT | z.B. "Nur nach Vorbestellung" |
| `sonderregel` | TEXT | z.B. "Automat 24/7" |

### Beziehungen
- N:1 → `Location`

### Beispieldaten

```json
[
  { "location_id": "a1b2...", "wochentag": 2, "oeffnet": "09:00", "schliesst": "18:00" },
  { "location_id": "a1b2...", "wochentag": 3, "oeffnet": "09:00", "schliesst": "18:00" },
  { "location_id": "a1b2...", "wochentag": 7, "geschlossen": true },
  { "location_id": "a1b2...", "sonderregel": "Milchautomat 24/7 erreichbar" }
]
```

---

## 3. ENTITÄT: ProductCategory

**Zweck:** Definiert die verfügbaren Produktkategorien / Produkt-Flags der App. Steuert Filter-UI, Safety-Warnings und Labels.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | TEXT PK | z.B. `rohmilch`, `wildfleisch` |
| `label_de` | TEXT | "Rohmilch" |
| `label_en` | TEXT | "Raw Milk" |
| `icon_name` | TEXT | Lucide-Icon-Name |
| `hat_safety_warning` | BOOLEAN | Auslöst Safety-Modal |
| `safety_text_de` | TEXT | Warning-Text (DE) |
| `safety_quelle` | TEXT | z.B. "§17 Tier-LMHV / BfR" |
| `sort_order` | SMALLINT | Reihenfolge in Filter-UI |
| `is_sensitiv` | BOOLEAN | Besondere Kennzeichnung nötig |
| `db_column` | TEXT | Entsprechender Boolean-Spaltenname in `locations` |

### Vollständige Produktkategorie-Liste

```sql
INSERT INTO product_categories VALUES
  ('rohmilch',       'Rohmilch',        'Raw Milk',       'droplet',       TRUE,  '§17 Tier-LMHV',  1,  TRUE,  'hat_rohmilch'),
  ('wildfleisch',    'Wildfleisch',     'Game Meat',      'target',        TRUE,  'Jagd-/VetR',     2,  TRUE,  'hat_wildfleisch'),
  ('organe',         'Innereien',       'Organ Meat',     'heart-pulse',   FALSE, NULL,             3,  FALSE, 'hat_organe'),
  ('fleisch',        'Fleisch',         'Meat',           'beef',          FALSE, NULL,             4,  FALSE, 'hat_fleisch'),
  ('fisch',          'Fisch',           'Fish',           'fish',          FALSE, NULL,             5,  FALSE, 'hat_fisch'),
  ('kaese',          'Käse',            'Cheese',         'cheese',        FALSE, NULL,             6,  FALSE, 'hat_kaese'),
  ('eier',           'Eier',            'Eggs',           'egg',           FALSE, NULL,             7,  FALSE, 'hat_eier'),
  ('honig_roh',      'Rohhonig',        'Raw Honey',      'flower',        FALSE, NULL,             8,  FALSE, 'hat_honig_roh'),
  ('fermentiertes',  'Fermentiertes',   'Fermented',      'flask-conical', FALSE, NULL,             9,  FALSE, 'hat_fermentiertes'),
  ('knochen',        'Knochen/Brühe',   'Bones/Broth',    'bone',          FALSE, NULL,             10, FALSE, 'hat_knochen'),
  ('blut',           'Tierblut',        'Animal Blood',   'droplets',      TRUE,  'Länderspez.',    11, TRUE,  'hat_blut'),
  ('colostrum',      'Colostrum',       'Colostrum',      'milk',          FALSE, NULL,             12, FALSE, 'hat_colostrum'),
  ('gemuese_obst',   'Obst & Gemüse',   'Fruit & Veg',    'apple',         FALSE, NULL,             13, FALSE, 'hat_gemuese_obst');
```

### Beziehungen
- Referenziert durch `SafetyWarning`
- Steuert Filter-UI in Flutter (aus statischem Enum oder DB geladen)

---

## 4. ENTITÄT: ProductAvailability

**Zweck:** Detaillierte, zeitlich variable Produktverfügbarkeit für eine Location. Ergänzt die simplen Boolean-Flags um saisonale und dynamische Informationen.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `location_id` | UUID FK | Location |
| `produkt_id` | TEXT FK | ProductCategory.id |
| `verfuegbar` | BOOLEAN | Aktuell verfügbar |
| `saisonal` | BOOLEAN | Nur saisonal |
| `saison_start_monat` | SMALLINT | 1–12 |
| `saison_ende_monat` | SMALLINT | 1–12 |
| `menge_hinweis` | TEXT | z.B. "Begrenzte Menge, bitte vorbestellen" |
| `preis_hinweis` | TEXT | z.B. "2,50 €/Liter" |
| `letzte_aktualisierung` | TIMESTAMPTZ | |
| `aktualisiert_von` | TEXT | `betreiber` / `redaktion` / `community` |

### Beziehungen
- N:1 → `Location`
- N:1 → `ProductCategory`

### Beispieldaten

```json
[
  {
    "location_id": "a1b2...",
    "produkt_id": "rohmilch",
    "verfuegbar": true,
    "saisonal": false,
    "preis_hinweis": "1,80 €/Liter",
    "menge_hinweis": "Automat täglich neu befüllt, ca. 100L verfügbar",
    "aktualisiert_von": "betreiber"
  },
  {
    "location_id": "a1b2...",
    "produkt_id": "wildfleisch",
    "verfuegbar": false,
    "saisonal": true,
    "saison_start_monat": 10,
    "saison_ende_monat": 1,
    "menge_hinweis": "Nur Herbst/Winter, bitte telefonisch anfragen",
    "aktualisiert_von": "redaktion"
  }
]
```

---

## 5. ENTITÄT: NewsItem

**Zweck:** Nachrichten und Updates zu Locations, Produkten und Regionen. Befüllt den News-Feed der App.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `typ` | ENUM | `neu`, `sortiment`, `saison`, `regional`, `info`, `betreiber`, `warnung` |
| `headline` | TEXT (max 200) | Überschrift |
| `zusammenfassung` | TEXT (max 500) | Kurze Beschreibung |
| `volltext` | TEXT | Optional langer Text |
| `quelle_url` | TEXT UNIQUE | Original-URL (für Upsert) |
| `quelle_name` | TEXT | z.B. "top agrar", "Betreiber" |
| `location_id` | UUID FK | Optionale Location-Verknüpfung |
| `region_tag` | TEXT | z.B. "München", "Österreich", "DACH" |
| `geo` | GEOGRAPHY(Point,4326) | Geo-Koordinate für Geo-Relevanz-Filter |
| `bild_url` | TEXT | Optional Hero-Bild |
| `veroeffentlicht_am` | TIMESTAMPTZ | Publikationszeitpunkt |
| `is_published` | BOOLEAN | Sichtbar in App |
| `is_betreiber_news` | BOOLEAN | Direkt vom Betreiber |
| `erstellt_am` | TIMESTAMPTZ | Auto |

### Beziehungen
- N:1 → `Location` (optional)
- Geo-Relevanz via `geo` Feld

### Beispieldaten

```json
[
  {
    "typ": "neu",
    "headline": "Neuer Demeter-Hofladen in Wien-Ottakring eröffnet",
    "zusammenfassung": "Der Hof Sonnenblick bietet ab sofort Rohmilch, Demeter-Käse und Weideeier direkt ab Hof an.",
    "quelle_url": "https://bioland.at/news/sonnenblick-2026",
    "quelle_name": "Bioland Austria",
    "location_id": "b2c3d4...",
    "region_tag": "Wien",
    "geo": { "type": "Point", "coordinates": [16.3038, 48.2082] },
    "veroeffentlicht_am": "2026-04-01T08:00:00Z",
    "is_published": true,
    "is_betreiber_news": false
  },
  {
    "typ": "saison",
    "headline": "Wildfleisch-Saison endet — letzte Chargen jetzt bestellen",
    "zusammenfassung": "Die Wildfleisch-Saison 2025/26 nähert sich dem Ende. Jetzt noch verfügbar bei 12 Anbietern in Bayern.",
    "quelle_url": null,
    "quelle_name": "Primal Location Redaktion",
    "region_tag": "Bayern",
    "veroeffentlicht_am": "2026-03-28T10:00:00Z",
    "is_published": true,
    "is_betreiber_news": false
  },
  {
    "typ": "betreiber",
    "headline": "Hof Muster: Ab Freitag wieder frischer Rohmilchkäse",
    "zusammenfassung": "Nach kurzer Pause wieder verfügbar: Rohmilchkäse vom Hofkäser, 3 Sorten.",
    "location_id": "a1b2c3...",
    "quelle_name": "Betreiber",
    "region_tag": "Bayern",
    "is_published": true,
    "is_betreiber_news": true
  }
]
```

---

## 6. ENTITÄT: SafetyWarning

**Zweck:** Definiert die Safety-Warning-Texte pro Produkt. Ermöglicht zentrale Pflege ohne App-Update.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | TEXT PK | = ProductCategory.id (z.B. `rohmilch`) |
| `titel_de` | TEXT | "Hinweis zu Rohmilch" |
| `text_de` | TEXT | Vollständiger Warning-Text |
| `text_kurzform_de` | TEXT | Inline-Kurzform für Detailseite |
| `quelle` | TEXT | "§17 Tier-LMHV / BfR" |
| `quelle_url` | TEXT | Link zur offiziellen Quelle |
| `schweregrad` | ENUM | `info`, `warnung`, `kritisch` |
| `zeige_modal_bei_filter` | BOOLEAN | Safety-Modal beim Setzen des Filters |
| `zeige_badge_auf_detailseite` | BOOLEAN | Inline-Banner auf Detailseite |
| `version` | TEXT | z.B. "2026-01" (für App-seitige Cache-Invalidierung) |

### Vollständige Safety-Warning-Daten

```json
[
  {
    "id": "rohmilch",
    "titel_de": "Hinweis zu Rohmilch",
    "text_de": "Rohmilch ist nicht pasteurisiert und kann Krankheitserreger wie Salmonellen, E.coli, EHEC und Listerien enthalten. Empfehlung: vor dem Verzehr abkochen. Nicht empfohlen für Kinder unter 5 Jahren, Schwangere, ältere Personen und Immungeschwächte.",
    "text_kurzform_de": "Rohmilch: vor dem Verzehr abkochen (§17 Tier-LMHV).",
    "quelle": "§17 Tier-LMHV / Bundesinstitut für Risikobewertung (BfR)",
    "schweregrad": "warnung",
    "zeige_modal_bei_filter": true,
    "zeige_badge_auf_detailseite": true
  },
  {
    "id": "wildfleisch",
    "titel_de": "Hinweis zu Wildfleisch",
    "text_de": "Wildfleisch von Wildschweinen muss auf Trichinen untersucht sein. Achte beim Direktkauf auf die Veterinärbescheinigung des Anbieters. Direktvermarktung ist in Deutschland auf einen Radius von 100 km um den Erlegungsort begrenzt.",
    "text_kurzform_de": "Wildschwein: Trichinentest erforderlich. Auf Veterinärbescheinigung achten.",
    "quelle": "§1 Tier-LMHV / Jagdrecht",
    "schweregrad": "warnung",
    "zeige_modal_bei_filter": true,
    "zeige_badge_auf_detailseite": true
  },
  {
    "id": "blut",
    "titel_de": "Hinweis zu Tierblut als Lebensmittel",
    "text_de": "Die Verfügbarkeit und Zulässigkeit von Tierblut als Lebensmittel ist regional und je nach Tierart unterschiedlich geregelt. Bitte informiere dich vor dem Kauf über die geltende Rechtslage in deinem Land.",
    "text_kurzform_de": "Regionalrechtlich unterschiedlich geregelt. Vor Kauf informieren.",
    "quelle": "Länderspezifisches Lebensmittelrecht",
    "schweregrad": "info",
    "zeige_modal_bei_filter": true,
    "zeige_badge_auf_detailseite": true
  },
  {
    "id": "colostrum",
    "titel_de": "Hinweis zu Colostrum",
    "text_de": "Colostrum (Biestmilch) ist kein standardisiertes Lebensmittel im Sinne des EU-Lebensmittelrechts. Produkte variieren stark in Zusammensetzung und Verarbeitung. Es gibt keine gesetzlich festgelegte Qualitätsnorm.",
    "text_kurzform_de": "Kein einheitlicher EU-Lebensmittelstandard. Herkunft und Verarbeitung prüfen.",
    "quelle": "EU-Lebensmittelrecht",
    "schweregrad": "info",
    "zeige_modal_bei_filter": false,
    "zeige_badge_auf_detailseite": true
  }
]
```

---

## 7. ENTITÄT: VerificationSource

**Zweck:** Dokumentiert woher die Daten einer Location stammen. Ermöglicht Nachvollziehbarkeit und gezielte Re-Verifikation.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `location_id` | UUID FK | Location |
| `quelle_typ` | ENUM | `manuell`, `osm`, `google_places`, `betreiber`, `community`, `demeter_vz`, `bioland_vz` |
| `quelle_url` | TEXT | Direkte URL zur Quelle |
| `quelle_id` | TEXT | Externe ID (OSM-Node-ID, Google Place ID etc.) |
| `importiert_am` | TIMESTAMPTZ | Wann importiert |
| `verifiziert_am` | TIMESTAMPTZ | Wann manuell bestätigt |
| `verifiziert_von` | TEXT | Redakteur-Kürzel |
| `felder_importiert` | TEXT[] | Welche Felder wurden aus dieser Quelle übernommen |
| `notiz` | TEXT | Interne Notiz zur Datenqualität |

### Beziehungen
- N:1 → `Location`

### Beispieldaten

```json
[
  {
    "location_id": "a1b2...",
    "quelle_typ": "osm",
    "quelle_url": "https://www.openstreetmap.org/node/1234567890",
    "quelle_id": "osm:node:1234567890",
    "importiert_am": "2026-02-10T09:00:00Z",
    "felder_importiert": ["name", "adresse_strasse", "adresse_ort", "adresse_plz", "geo", "telefon", "website", "oeffnungszeiten"]
  },
  {
    "location_id": "a1b2...",
    "quelle_typ": "manuell",
    "verifiziert_am": "2026-03-15T10:00:00Z",
    "verifiziert_von": "redaktion_fl",
    "felder_importiert": ["hat_rohmilch", "hat_rohmilch_automat", "hat_eier", "zertifizierungen", "kurzbeschreibung", "besonderheiten"],
    "notiz": "Betreiber telefonisch kontaktiert, alle Angaben bestätigt"
  }
]
```

---

## 8. ENTITÄT: Chain / Brand

**Zweck:** Verknüpft mehrere Locations eines Betreibers oder einer Kette (z.B. mehrere Alnatura-Filialen oder Höfe einer Betreibergruppe).

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `name` | TEXT | z.B. "Alnatura", "Denns", "Biohennen GmbH" |
| `typ` | ENUM | `kette`, `gruppe`, `franchise`, `kooperative` |
| `website` | TEXT | |
| `logo_url` | TEXT | |
| `beschreibung` | TEXT | |
| `zertifizierungen` | ENUM[] | Zertifizierungen der Gesamtmarke |
| `land` | ENUM[] | In welchen Ländern aktiv |

### Beziehungen
- 1:N → `Location`

### Verwendung
Primär für Biomarktketten. Hofläden haben i.d.R. keine Chain. Für MVP kaum relevant — V2.

---

## 9. ENTITÄT: ReviewSummary (V2)

**Zweck:** KI-generierte oder aggregierte Zusammenfassung von Nutzerbewertungen. Ergänzt klassische Sterne-Bewertungen um qualitative Dimensionen.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `location_id` | UUID FK UNIQUE | 1:1 zu Location |
| `gesamt_score` | NUMERIC(3,2) | 0.0–5.0, gewichteter Durchschnitt |
| `produktqualitaet_score` | NUMERIC(3,2) | 0.0–5.0 |
| `frische_score` | NUMERIC(3,2) | 0.0–5.0 |
| `service_score` | NUMERIC(3,2) | 0.0–5.0 |
| `sortiment_score` | NUMERIC(3,2) | 0.0–5.0 |
| `preis_leistung_score` | NUMERIC(3,2) | 0.0–5.0 |
| `anzahl_bewertungen` | INTEGER | Basis |
| `zusammenfassung_text` | TEXT | KI-generierter Freitext ("Kunden loben besonders...") |
| `top_tags_positiv` | TEXT[] | z.B. ["frische Rohmilch", "freundlicher Service"] |
| `top_tags_negativ` | TEXT[] | z.B. ["Parkplatz knapp"] |
| `letzte_berechnung` | TIMESTAMPTZ | |

### Beziehungen
- 1:1 → `Location`

### Beispieldaten

```json
{
  "location_id": "a1b2...",
  "gesamt_score": 4.7,
  "produktqualitaet_score": 4.9,
  "frische_score": 4.8,
  "service_score": 4.5,
  "sortiment_score": 4.3,
  "preis_leistung_score": 4.6,
  "anzahl_bewertungen": 34,
  "zusammenfassung_text": "Kunden loben besonders die hohe Qualität der Rohmilch und die freundliche Atmosphäre. Der Milchautomat wird als zuverlässig beschrieben.",
  "top_tags_positiv": ["frische Rohmilch", "Demeter-Qualität", "freundliche Betreiber"],
  "top_tags_negativ": ["manchmal ausverkauft"],
  "letzte_berechnung": "2026-04-01T06:00:00Z"
}
```

---

## 10. ENTITÄT: UserFavorite (V2)

**Zweck:** Persistente Favoriten-Speicherung pro Nutzer (V2, wenn User-Auth eingeführt). In V1 lokal via Hive.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `user_id` | UUID FK | auth.users |
| `location_id` | UUID FK | Location |
| `gespeichert_am` | TIMESTAMPTZ | |
| `notiz` | TEXT | Persönliche Notiz des Nutzers (optional) |

### V1 Alternative (Hive lokal)

```dart
// lib/data/datasources/local/favorites_local_datasource.dart

@HiveType(typeId: 0)
class FavoriteEntry extends HiveObject {
  @HiveField(0)
  String locationId;

  @HiveField(1)
  DateTime savedAt;

  @HiveField(2)
  String? locationName;  // Cached für Offline-Anzeige

  @HiveField(3)
  String? locationKategorie;
}
```

---

## 11. ENTITÄT: UserAlert (V2)

**Zweck:** Nutzer kann Benachrichtigungen für bestimmte Produkte, Regionen oder Betriebe abonnieren.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `user_id` | UUID FK | |
| `push_token` | TEXT | Firebase/APNs Token |
| `alert_typ` | ENUM | `produkt`, `region`, `location` |
| `produkt_id` | TEXT | ProductCategory.id (wenn alert_typ = produkt) |
| `region_tag` | TEXT | z.B. "München" (wenn alert_typ = region) |
| `location_id` | UUID FK | (wenn alert_typ = location) |
| `radius_km` | FLOAT | Radius für Geo-Alerts |
| `aktiv` | BOOLEAN | |
| `erstellt_am` | TIMESTAMPTZ | |

---

## 12. ENTITÄT: SuggestedEdit

**Zweck:** Nutzer und Community können Änderungsvorschläge einreichen (bestehende Location) oder neue Orte melden.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `location_id` | UUID FK | NULL = neuer Ort |
| `edit_typ` | ENUM | `neue_location`, `info_aendern`, `location_geschlossen`, `produkt_aendern`, `sonstiges` |
| `vorgeschlagener_name` | TEXT | |
| `vorgeschlagene_adresse` | TEXT | |
| `vorgeschlagenes_geo` | GEOGRAPHY(Point,4326) | |
| `vorgeschlagene_kategorie` | ENUM | |
| `vorgeschlagene_produkte` | JSONB | `{"hat_rohmilch": true, "hat_eier": true}` |
| `beschreibung` | TEXT | Freier Hinweis des Meldenden |
| `foto_url` | TEXT | Optional hochgeladenes Foto |
| `kontakt_email` | TEXT | Optional für Rückfragen |
| `vertrauensscore_meldender` | NUMERIC(3,2) | Basis: anonyme User = 0.3, verifizierte = 0.7 |
| `status` | ENUM | `offen`, `angenommen`, `abgelehnt`, `in_pruefung` |
| `bearbeitet_von` | TEXT | Redakteur |
| `bearbeitet_am` | TIMESTAMPTZ | |
| `erstellt_am` | TIMESTAMPTZ | |

### Beziehungen
- N:1 → `Location` (optional — NULL bei neuer Location)

### Beispieldaten

```json
{
  "location_id": null,
  "edit_typ": "neue_location",
  "vorgeschlagener_name": "Imkerei Waldblüte",
  "vorgeschlagene_adresse": "Forstweg 12, 83022 Rosenheim",
  "vorgeschlagenes_geo": { "type": "Point", "coordinates": [12.1281, 47.8561] },
  "vorgeschlagene_kategorie": "imker",
  "vorgeschlagene_produkte": { "hat_honig_roh": true, "hat_fermentiertes": false },
  "beschreibung": "Habe den Hofladen letzte Woche entdeckt. Sehr guter Rohhonig, auch Propolis-Produkte.",
  "kontakt_email": "nutzer@example.com",
  "status": "offen",
  "erstellt_am": "2026-04-03T14:22:00Z"
}
```

---

## 13. ENTITÄT: Tag

**Zweck:** Flexibles Freitext-Tagging für Locations. Ermöglicht Suche und Discovery über freie Begriffe.

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `name` | TEXT UNIQUE | z.B. `rohmilchkäse`, `almhaltung`, `hausschlachtung` |
| `kategorie` | TEXT | z.B. `produkt`, `haltung`, `verarbeitung`, `besonderheit` |
| `usage_count` | INTEGER | Wie oft verwendet (Auto-Counter) |

### Verbindungstabelle

```sql
CREATE TABLE location_tags (
  location_id UUID REFERENCES locations(id) ON DELETE CASCADE,
  tag_id      UUID REFERENCES tags(id) ON DELETE CASCADE,
  PRIMARY KEY (location_id, tag_id)
);
```

### Beispiel-Tags

```
rohmilchkäse      / produkt
hausschlachtung   / verarbeitung
almhaltung        / haltung
weidehaltung      / haltung
freilandhaltung   / haltung
bio_seit_1985     / besonderheit
milchautomat_24h  / besonderheit
vorbestellung     / besonderheit
online_bestellung / besonderheit
lieferung         / besonderheit
saisonbetrieb     / betrieb
familienunternehmen / betrieb
```

---

## 14. ENTITÄT: MediaAsset

**Zweck:** Fotos und Medien zu einer Location. Aus verschiedenen Quellen (Betreiber, Google Places, Community).

### Felder

| Feld | Typ | Beschreibung |
|------|-----|-------------|
| `id` | UUID | PK |
| `location_id` | UUID FK | Location |
| `url` | TEXT | Supabase Storage URL oder externe URL |
| `thumbnail_url` | TEXT | Vorschau-URL (kleinere Version) |
| `quelle` | ENUM | `betreiber`, `google_places`, `community`, `redaktion` |
| `alt_text` | TEXT | Barrierefreiheit |
| `sort_order` | SMALLINT | Reihenfolge (0 = Hauptfoto) |
| `ist_hauptfoto` | BOOLEAN | |
| `breite_px` | INTEGER | |
| `hoehe_px` | INTEGER | |
| `hochgeladen_am` | TIMESTAMPTZ | |
| `moderation_status` | ENUM | `freigegeben`, `in_pruefung`, `abgelehnt` |

### Beziehungen
- N:1 → `Location`

---

## 15. VOLLSTÄNDIGES ER-DIAGRAMM (Textform)

```
locations (1) ────────── (N) opening_hours
locations (1) ────────── (N) product_availability ── (N) product_categories (1)
locations (1) ────────── (N) media_assets
locations (1) ────────── (N) verification_sources
locations (1) ────────── (1) review_summaries         [V2]
locations (1) ────────── (N) suggested_edits
locations (1) ────────── (N) news_items               [optional]
locations (N) ────────── (M) tags                     [via location_tags]
locations (N) ────────── (1) chains                   [optional]

product_categories (1) ── (1) safety_warnings

users (1)  ────────────── (N) user_favorites ─── (N) locations (1)  [V2]
users (1)  ────────────── (N) user_alerts                             [V2]
```

---

## 16. MIGRATIONS-REIHENFOLGE (SQL)

```
001_extensions.sql          → postgis, pg_trgm, unaccent
002_enums.sql               → alle ENUM TYPES
003_chains.sql              → chains Tabelle
004_locations.sql           → locations Haupttabelle
005_opening_hours.sql       → opening_hours
006_product_categories.sql  → product_categories + Seed-Daten
007_product_availability.sql
008_safety_warnings.sql     → safety_warnings + Seed-Daten
009_verification_sources.sql
010_media_assets.sql
011_tags.sql                → tags + location_tags
012_news_items.sql
013_suggested_edits.sql
014_review_summaries.sql    [V2]
015_users_auth.sql          [V2] → user_favorites, user_alerts
016_indexes.sql             → alle Indexes
017_rls_policies.sql        → Row Level Security
018_functions.sql           → get_nearby_locations RPC + Trigger
019_seed_data.sql           → product_categories + safety_warnings Seed
```

---

## 17. DART MODELS (Flutter)

```dart
// lib/data/models/location.dart

class Location {
  final String id;
  final String slug;
  final String name;
  final LocationCategory kategorie;
  final String adresseOrt;
  final String? adressePlz;
  final String? bundesland;
  final CountryCode land;
  final double lat;
  final double lng;
  final String? telefon;
  final String? website;
  final OpeningHours? oeffnungszeiten;
  final int? preisniveau;

  // Produkt-Flags
  final bool hatRohmilch;
  final bool hatRohmilchAutomat;
  final bool hatWildfleisch;
  final bool hatOrgane;
  final bool hatBlut;
  final bool hatColostrum;
  final bool hatFisch;
  final bool hatKaese;
  final bool hatFleisch;
  final bool hatEier;
  final bool hatHonigRoh;
  final bool hatFermentiertes;
  final bool hatKnochen;

  final List<CertificationType> zertifizierungen;
  final String? kurzbeschreibung;
  final String? besonderheiten;
  final TrustLevel trustLevel;
  final double quellenvertrauensscore;
  final DateTime? letzteVerifikation;

  // Computed (aus Query)
  final double? distanzMeter;

  // Computed getter
  double? get distanzKm =>
    distanzMeter != null ? distanzMeter! / 1000 : null;

  String get distanzFormatiert {
    if (distanzMeter == null) return '';
    if (distanzMeter! < 1000) return '${distanzMeter!.round()} m';
    return '${(distanzMeter! / 1000).toStringAsFixed(1)} km';
  }

  bool get hatSafetyProdukt =>
    hatRohmilch || hatWildfleisch || hatBlut || hatColostrum;

  List<String> get aktiveProdukteIds {
    return [
      if (hatRohmilch)      'rohmilch',
      if (hatWildfleisch)   'wildfleisch',
      if (hatOrgane)        'organe',
      if (hatFisch)         'fisch',
      if (hatKaese)         'kaese',
      if (hatFleisch)       'fleisch',
      if (hatEier)          'eier',
      if (hatHonigRoh)      'honig_roh',
      if (hatFermentiertes) 'fermentiertes',
      if (hatKnochen)       'knochen',
      if (hatBlut)          'blut',
      if (hatColostrum)     'colostrum',
    ];
  }

  factory Location.fromJson(Map<String, dynamic> json) => Location(
    id: json['id'],
    slug: json['slug'],
    name: json['name'],
    kategorie: LocationCategory.fromString(json['kategorie']),
    adresseOrt: json['adresse_ort'],
    adressePlz: json['adresse_plz'],
    bundesland: json['bundesland'],
    land: CountryCode.fromString(json['land']),
    lat: (json['distanz_meter'] != null)
      ? _extractLat(json['geo'])
      : (json['lat'] ?? 0.0),
    lng: _extractLng(json['geo']),
    telefon: json['telefon'],
    website: json['website'],
    preisniveau: json['preisniveau'],
    hatRohmilch: json['hat_rohmilch'] ?? false,
    hatRohmilchAutomat: json['hat_rohmilch_automat'] ?? false,
    hatWildfleisch: json['hat_wildfleisch'] ?? false,
    hatOrgane: json['hat_organe'] ?? false,
    hatBlut: json['hat_blut'] ?? false,
    hatColostrum: json['hat_colostrum'] ?? false,
    hatFisch: json['hat_fisch'] ?? false,
    hatKaese: json['hat_kaese'] ?? false,
    hatFleisch: json['hat_fleisch'] ?? false,
    hatEier: json['hat_eier'] ?? false,
    hatHonigRoh: json['hat_honig_roh'] ?? false,
    hatFermentiertes: json['hat_fermentiertes'] ?? false,
    hatKnochen: json['hat_knochen'] ?? false,
    zertifizierungen: (json['zertifizierungen'] as List? ?? [])
      .map((e) => CertificationType.fromString(e))
      .toList(),
    kurzbeschreibung: json['kurzbeschreibung'],
    besonderheiten: json['besonderheiten'],
    trustLevel: TrustLevel.fromString(json['trust_level']),
    quellenvertrauensscore: (json['quellenvertrauensscore'] ?? 0.6).toDouble(),
    letzteVerifikation: json['letzte_verifikation'] != null
      ? DateTime.parse(json['letzte_verifikation'])
      : null,
    distanzMeter: json['distanz_meter']?.toDouble(),
  );
}


// lib/data/models/location_filters.dart

class LocationFilters {
  final Map<ProductFlag, bool> products;
  final List<LocationCategory>? kategorien;
  final List<CertificationType>? zertifizierungen;
  final double radiusKm;
  final bool onlyOpen;
  final bool onlyVerified;

  const LocationFilters({
    this.products = const {},
    this.kategorien,
    this.zertifizierungen,
    this.radiusKm = 10.0,
    this.onlyOpen = false,
    this.onlyVerified = false,
  });

  bool get hasActiveFilters =>
    products.values.any((v) => v) ||
    (kategorien?.isNotEmpty ?? false) ||
    (zertifizierungen?.isNotEmpty ?? false) ||
    onlyOpen ||
    onlyVerified;

  int get activeFilterCount =>
    products.values.where((v) => v).length +
    (kategorien?.length ?? 0) +
    (zertifizierungen?.length ?? 0) +
    (onlyOpen ? 1 : 0) +
    (onlyVerified ? 1 : 0);

  LocationFilters copyWith({ ... }) => LocationFilters( ... );
}
```

---

*Primal Location Phase 6 — Abgeschlossen April 2026*
