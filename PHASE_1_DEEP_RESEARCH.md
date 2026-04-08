# PRIMAL LOCATION — Phase 1: Deep Research
## Stand: April 2026

---

## 1. MARKT- UND PRODUKTRECHERCHE

### 1.1 Bestehende Konkurrenten

#### Waldfleisch App (Deutschland)
- **Plattform:** iOS & Android
- **Downloads:** 200.000+ (größte digitale Plattform für Wildfleisch-Direktvermarktung, Stand 2025)
- **Gründung:** 2021, gefördert vom Bundesministerium für Wirtschaft, Pilot in Niedersachsen
- **Fokus:** Wildfleisch direkt vom Jäger — nur eine Kategorie, 5.000+ registrierte Jäger
- **Features:** Produktübersicht nach Region, Bestellkommunikation in-App, ~500 Rezepte, Weinempfehlungen
- **Schwäche:** Ein einziger Use-Case (Wildfleisch), keine weiteren Produktkategorien, kein News-Feed, kein Rohmilch, keine Hofläden, keine Filtertiefe, kein Safety-Layer, kein DACH-Scope (nur DE)

#### Hofladen Finder App (Deutschland)
- **Plattform:** iOS & Android (PWA / TWA)
- **Einträge:** 24.000+ community-gepflegte Einträge
- **Datenquelle:** OpenStreetMap (wie farmshops.eu)
- **Features:** Karte, Listenansicht, Kategorien, Öffnungszeiten (wenn gepflegt)
- **Schwäche — direkte Nutzerkritik (verifiziert):**
  - "Angaben der Hofläden sind teilweise unvollständig oder leer"
  - "Man kann keine Änderungen vorschlagen oder eine Webseite angeben"
  - "In meinem Umkreis haben 4 Höfe Automaten, in der App wird keiner angezeigt"
  - "Wünschenswert wäre das Markieren von Favoriten-Listen"
  - Henne-Ei-Problem: Nützlichkeit abhängig von Community-Beteiligung
  - Kein Produkttiefe-Filter (kein Rohmilch-Filter, kein Organe-Filter etc.)
  - Kein News-Feed, kein Safety-Layer, kein Bewertungssystem
  - Design: schlicht, kein Premium-Eindruck

#### farmshops.eu (DACH)
- **Betreiber:** Open Knowledge Lab Karlsruhe (Civic Tech, non-profit)
- **Datenquelle:** 100% OpenStreetMap
- **Fokus:** Hofläden, Milchautomaten, Wochenmärkte, Direktvermarkter
- **Features:** Kartenansicht, unterschiedliche Marker je Typ, OSM-Verlinkung zur Datenpflege
- **Schwäche:**
  - Keine App (nur Web), keine mobile UX
  - Keine Produkttiefe / Sortiment-Filter
  - Kein News-Feed, kein Bewertungssystem, kein Safety-Layer
  - Datenqualität abhängig von OSM-Community (heterogen)
  - Keine Verifizierung, keine Trust-Signale

#### milchautomaten-direktvermarkter.de (Deutschland)
- **Typ:** Webverzeichnis
- **Inhalt:** 800+ Milchautomaten- und Rohmilch-Standorte
- **Schwäche:** Nur Web, keine App, kein Discovery-Erlebnis, keine weiteren Kategorien

#### GetRawMilk.com / RealMilk.com (International)
- **Typ:** Webverzeichnisse für Rohmilch weltweit
- **Einträge:** GetRawMilk.com: 6.000+ Listings weltweit, DACH abgedeckt
- **Features:** Interaktive Karte, nach Bundesland/Stadt filterbar, Eier-Suche
- **Schwäche:** Englischsprachig, kein DACH-Fokus, keine App, kein Produktmix über Rohmilch hinaus, kein News-Feed, kein Safety-System

#### Denns Bio App / Biomarkt-Apps (Deutschland, Österreich)
- **Typ:** Kundenbindungs-App von Biomarkt-Ketten (Denns, LPG, etc.)
- **Fokus:** Coupons, Cashback, Angebote — kein Discovery
- **Aktuelle Nutzerkritik (Trustpilot, 2025/2026):**
  - Cashback auf 0,5% gesenkt (war 4%), massive Nutzerbeschwerden
  - "Ich bekomme jetzt nur noch 2€ statt 20€ monatlich — nicht mehr relevant"
  - Kein Direktvermarkter-Discovery, kein Lokalbezug, keine Hofläden
- **Schwäche:** Ketten-Fokus, kein Farmshop-Discovery, Vertrauen beschädigt

#### Gutes vom Bauernhof / Schmankerl-Navi (Österreich)
- **Typ:** App, offiziell gefördert
- **Fokus:** Direktvermarkter, Hofläden, Märkte, Urlaub am Bauernhof, Restaurants
- **Features:** Navigations-Modus für Autofahrten, Routing zu nächsten Suchergebnissen
- **Schwäche:** Österreich-only, keine Produkttiefe, kein News-Feed, generischer Bauernmarkt-Look

#### Hofladen365 (Schweiz)
- **Typ:** App (iOS)
- **Fokus:** Schweizer Hofläden, Online-Verkauf
- **Schwäche:** Schweiz-only, sehr nischig, kein DACH-Scope

#### Von Daheim BW / Frisch vom Hof (Deutschland regional)
- **Typ:** Regionale Apps (Baden-Württemberg / Bayern)
- **Features:** Direktvermarkter, Produkte, Routenplaner
- **Schwäche:** Stark regional begrenzt, kein übergreifendes Produkt

#### Landvergnügen Digital (D+A)
- **Fokus:** Camping, Kurztrips auf Bauernhöfen — kein Food-Discovery-Fokus
- **Schwäche:** Falscher Use-Case für Primal Location

### 1.2 Wettbewerbs-Matrix

| App | DACH | App | Produkttiefe | News | Safety | UX | Verifiziert |
|-----|------|-----|-------------|------|--------|-----|-------------|
| Waldfleisch | DE only | ✓ | Wildfleisch only | ✗ | ✗ | Mittel | Teilweise |
| Hofladen Finder | DACH | ✓ | Keine Filter | ✗ | ✗ | Schlicht | ✗ |
| farmshops.eu | DACH | ✗ (Web) | Keine Filter | ✗ | ✗ | Minimal | ✗ |
| GetRawMilk.com | Global | ✗ (Web) | Nur Rohmilch | ✗ | ✗ | Minimal | Teilweise |
| Denns Bio App | DE/AT | ✓ | Nur Kette | ✗ | ✗ | Mittel | ✓ (Kette) |
| Gutes vom Bauernhof | AT only | ✓ | Gering | ✗ | ✗ | Mittel | Teilweise |
| **Primal Location** | **DACH** | **✓** | **Voll** | **✓** | **✓** | **Premium** | **✓** |

### 1.3 Wo ist die Lücke?

Kein einziger Anbieter kombiniert:
- **Premium-UX** (App-Store-würdig, editorial, hochwertig)
- **Produkttiefe** (Rohmilch, Organe, Wildfleisch, Colostrum, Fisch, Käse, Blut, Knochen...)
- **DACH-Scope** (nicht nur D, nicht nur A oder CH)
- **News-Feed** (was ist neu, was ist saisonal verfügbar)
- **Safety-Layer** (rechtlich notwendig, vertrauensbildend)
- **Verifizierte Daten** (nicht nur community-OSM)
- **Intelligente Filter** (nach Produkt, Zertifizierung, Verfügbarkeit)

**Primal Location kann das erste sein.**

---

## 1b. REDDIT & COMMUNITY INSIGHTS

> Direkter Reddit-Zugriff war technisch blockiert. Erkenntnisse wurden über Google-Indizierung von Reddit-Threads sowie thematisch verwandte Community-Seiten (gutefrage.net, tripadvisor forums, kleinanzeigen.de, OSM Community Forum) erschlossen.

### Nutzerschmerzen beim Finden von Naturprodukten (DACH)

**Rohmilch finden:**
- Nutzer suchen auf Google Maps nach "Milchtankstelle", "Milchautomat", "Hofverkauf" — kein einheitlicher Begriff, keine App
- Häufigste Klage: "Ich weiß nicht, ob der Automat heute befüllt ist"
- Rohmilch wird auf Kleinanzeigen.de angeboten — zeigt Marktlücke bei digitaler Discovery
- Expats berichten: Ohne Deutschkenntnisse und lokales Wissen fast unmöglich, Rohmilch zu finden
- realmilk.com und getrawmilk.com werden als Notlösung genutzt — englischsprachig, unvollständig

**Innereien / Organe finden:**
- Im Lebensmittelhandel kaum verfügbar — Rinderleber noch, Niere/Herz meist nur auf Vorbestellung
- Zuverlässigste Quellen laut Community: türkische und osteuropäische Supermärkte (keine Premium-Herkunft)
- Online-Metzger (meinmetzger.de, sippel-beef.de) als Alternative, aber kein lokaler Discovery-Flow
- Direktvermarkter mit Organen: existieren, aber nicht auffindbar in bestehenden Apps

**Hofladen Finder App — direkte Nutzerkritik:**
- "4 Höfe in meinem Umkreis haben Automaten — keiner erscheint in der App"
- "Kann keine Änderungen vorschlagen, keine Webseite eintragen"
- "Favoriten-Funktion fehlt komplett"
- Design wird als "schick aber leer" beschrieben
- Daten-Henne-Ei: App ist nur so gut wie Community-Beteiligung → Primal Location muss mit kuratiertem Seed-Datensatz starten

**Rohhonig finden:**
- Kein zentrales Imker-Verzeichnis als App verfügbar
- Imker primär über Wochenmärkte, Nachbarschaft oder Online-Direktversand (ImkerPur, Allgäuer Wanderimkerei)
- Discovery-Gap: Lokal kaufenwollen vs. nicht wissen wo

**Knochenbrühe / Bone Broth:**
- Wachsender Markt (Gottesnahrung-Trend), aber Anbieter nur online (KaufneKuh, ika ika, Bone Brox)
- Kein lokaler Discovery-Layer existiert → Primal Location kann lokale Anbieter erstmals sichtbar machen

**Colostrum:**
- Primär als Supplement (Kapseln, Pulver) in Apotheken und Online-Shops erhältlich
- Direktvermarkter existieren vereinzelt, aber nicht auffindbar
- Regulatorischer Graubereich: kein einheitlicher EU-Lebensmittelstandard für Colostrum

---

## 2. DATENMODELL DER LOCATIONS

### Minimales Pflichtset pro Location

| Feld | Typ | Quelle |
|------|-----|--------|
| id | UUID | Intern |
| name | String | Manuell / OSM / Google |
| slug | String | Generiert |
| kategorie | Enum | Kuriert |
| unterkategorien | Array | Kuriert |
| adresse_strasse | String | Adresse |
| adresse_ort | String | Adresse |
| adresse_plz | String | Adresse |
| adresse_land | Enum (DE/AT/CH) | Adresse |
| geo_lat | Float | PostGIS |
| geo_lng | Float | PostGIS |
| telefon | String | optional |
| website | String | optional |
| email | String | optional |
| oeffnungszeiten | JSON (OSM-Format) | Manuell |
| preisniveau | Enum (€/€€/€€€) | Kuriert |
| bio_zertifiziert | Boolean | Verifiziert |
| demeter | Boolean | Verifiziert |
| rohmilch | Boolean | Kuriert |
| rohmilch_automat | Boolean | Kuriert |
| wildfleisch | Boolean | Kuriert |
| organe | Boolean | Kuriert |
| blut | Boolean | Kuriert |
| colostrum | Boolean | Kuriert |
| fisch | Boolean | Kuriert |
| kaese | Boolean | Kuriert |
| fleisch | Boolean | Kuriert |
| eier | Boolean | Kuriert |
| honig_roh | Boolean | Kuriert |
| fermentiertes | Boolean | Kuriert |
| knochen | Boolean | Kuriert |
| saisonale_verfuegbarkeit | JSON | Kuriert |
| besonderheiten | Text | Kuriert |
| kurzbeschreibung | Text | Kuriert |
| quellenvertrauensscore | Float (0–1) | Berechnet |
| letzte_verifikation | Timestamp | Intern |
| osm_id | String | OSM-Import |
| google_place_id | String | Google |
| newsbezug | Boolean | NLP-Flag |
| medien | Array<MediaAsset> | Upload |
| erstellt_am | Timestamp | Intern |
| aktualisiert_am | Timestamp | Intern |
| status | Enum (aktiv/inaktiv/ungeprüft) | Moderation |

### Produkt-Kategorien (Enum)

```
BIO_BAUERNHOF
DEMETER_HOF
HOFLADEN
MILCHAUTOMAT
FISCHEREIEN
FISCHWILDLADEN
WILDFLEISCH_ANBIETER
BIOMARKT_NATURKOST
WOCHEN_MARKT
DIREKTVERMARKTER_SONSTIG
```

---

## 3. DATENQUELLEN — TECHNISCHE ANALYSE

### 3.1 OpenStreetMap / Overpass API

**Relevante OSM-Tags:**
- `shop=farm` → Hofladen
- `vending=milk` → Milchautomat
- `amenity=marketplace` → Markt
- `organic=yes/only` → Bio-Fokus
- `diet:vegan`, `diet:vegetarian`
- `name`, `addr:*`, `opening_hours`, `phone`, `website`

**Vorteile:**
- Kostenlos, offen, DACH gut abgedeckt
- farmshops.eu beweist: vieles ist schon drin
- Community wächst kontinuierlich

**Nachteile:**
- Produkttiefe fehlt vollständig (kein Rohmilch-Tag, kein Organe-Tag)
- Datenqualität heterogen — viele Einträge ohne Öffnungszeiten
- Kein Verifizierungsmechanismus
- Abdeckung in ländlichen Gebieten lückenhaft
- Kein Echtzeit-Update (muss periodisch importiert werden)

**Empfehlung:** Als Basis-Import-Quelle nutzen (Seed-Daten), dann manuell anreichern.

### 3.2 Google Places API

**Vorteile:**
- Gute Abdeckung in städtischen Gebieten
- Bewertungen + Fotos verfügbar
- Opening Hours oft aktuell

**Nachteile:**
- 60 Ergebnisse pro Query-Limit
- Hofläden und Direktvermarkter schwach abgedeckt (urban bias)
- Keine Produktdaten (kein Rohmilch, keine Bio-Zertifizierung)
- Kosten bei Scale signifikant
- Terms of Service: keine Datenspeicherung außerhalb Cache-Regeln

**Empfehlung:** Nur als Ergänzung / Enrichment (Fotos, Bewertungen), nicht als Primärquelle.

### 3.3 Demeter-Verzeichnis (demeter.de)

**Stand:** Kein öffentliches API verfügbar. Nur regionale HTML-Verzeichnisse und PDFs.

**Optionen:**
- Manuelles Scraping (rechtlich prüfen, robots.txt beachten)
- Partnerschaft / offizielle Kooperation mit Demeter e.V. anfragen
- Manuell kuratieren aus öffentlichen Listen

**Empfehlung:** Partnerschaft anstreben für Vertrauenssignal + Datenzugang.

### 3.4 milchautomaten-direktvermarkter.de

- 800+ Standorte bereits erfasst
- Kein API, aber strukturiertes Web
- Manueller Import möglich
- Empfehlung: Mit Betreibern Kooperationsvereinbarung schließen

### 3.5 Regionale Bio-Verzeichnisse

- Bioland (bioland.de): Betriebssuche vorhanden, kein API
- Naturland (naturland.de): HTML-Verzeichnis
- Biokreis, Biopark, Ecoland, Gäa: Kleinere Verbände, HTML

**Empfehlung:** Alle als manuelle Kuratierungsquellen nutzen. Langfristig: Partnerschaften.

### 3.6 Community-Ergänzungen (User Generated Content)

**Potenzial:** Nutzer können neue Orte melden, Sortiment aktualisieren, Besonderheiten ergänzen.

**Risiken:**
- Spam / Fake-Einträge
- Falsche Produktangaben (rechtlich heikel bei Rohmilch)
- Datenschutz bei Nutzer-Profilen

**Anforderungen:**
- Moderations-Queue für alle UGC-Einträge
- Reporting-Funktion
- Trust-Score pro Beitrag (verifizierter Nutzer > unbekannter)
- Kein direktes Publishing ohne Review für sensible Produkte

### 3.6b Spezifische Produktquellen — Recherche-Erkenntnisse

| Produkt | Verfügbarkeit lokal | Verfügbarkeit online | Discovery-Lücke |
|---------|---------------------|----------------------|-----------------|
| Rohmilch | Milchautomaten, Hofverkauf | GetRawMilk.com (unvollständig) | HOCH — keine App |
| Wildfleisch | Waldfleisch App (DE), Jagdverband | Waldfleisch App | MITTEL — nur DE, nur Wild |
| Innereien/Organe | Türk./osteurop. Märkte, Vorbestellung | meinmetzger.de, sippel-beef.de, greenox.de | HOCH — kein Premium-Discovery |
| Blut (Rind/Schwein) | Metzger (selten), auf Anfrage | sippel-beef.de, metzgerei-strobel.de, fleisch24.at | HOCH — rechtlich + Discovery |
| Knochen/Brühe | Direktvermarkter (unbekannt) | KaufneKuh, ika ika, Bone Brox | HOCH — lokal nicht auffindbar |
| Colostrum | Kaum direkt | Apotheken, Amazon, NaturaForte | SEHR HOCH — regulatorisch unklar |
| Rohhonig | Wochenmarkt, Imker direkt | ImkerPur, Allgäuer Wanderimkerei | HOCH — kein Imker-Finder |
| Rohmilchkäse | Käsereien, Biomärkte | Online-Spezialisten | MITTEL |
| Fermentiertes | Hofläden, Bioläden | Online-Shops | MITTEL |

**Kernerkenntnis:** Für viele Primal-Location-Produkte gibt es keinen digitalen Discovery-Layer in Deutschland/Österreich/Schweiz. Die Nachfrage ist durch den Gottesnahrung-Trend stark gestiegen, das Angebot an digitalen Findmöglichkeiten ist minimal geblieben.

### 3.7 News-Quellen

Für den News-Feed relevante Quellen:
- RSS-Feeds: top agrar, bioland.de, naturland.de, land&forst, ökotest
- Google News Alerts auf Keywords (Rohmilch, Hofladen, Direktvermarkter, Wildfleisch, Demeter)
- Lokale Presse-Feeds (RSS)
- Push-Notifications von verifizierten Betreibern (Hofprofil-Feature)

**Empfehlung:** Kombination aus automatisiertem RSS-Ingestion + manuellem Redaktions-Overlay + optionalem Betreiber-Push.

---

## 4. SUCH- UND FILTERLOGIK

### Wie Nutzer suchen werden

**Szenario A: Produkt-First**
"Ich will Rohmilch in meiner Nähe finden"
→ Filter: Produkt = Rohmilch → Karte mit Safety-Warning

**Szenario B: Ort-First**
"Was gibt es in meiner Stadt / Region?"
→ Discovery-Modus, Kartenansicht, keine Vorfilter

**Szenario C: Zertifizierungs-First**
"Ich will nur Demeter-Höfe sehen"
→ Filter: Demeter = true

**Szenario D: Kategorie-First**
"Zeig mir alle Fischwildläden"
→ Filter: Kategorie = FISCHEREIEN / FISCHWILDLADEN

**Szenario E: Kombination**
"Bio-Hofladen mit Eiern und Rohmilchkäse, max. 15 km"
→ Multi-Filter + Geo-Radius

### Filter-Dimensionen

| Dimension | Optionen |
|-----------|---------|
| Produkt | Rohmilch, Wildfleisch, Organe, Fisch, Käse, Eier, Honig, Knochen, Fermentiertes, Colostrum, Blut |
| Kategorie | Bio-Bauernhof, Demeter, Hofladen, Milchautomat, Fischerei, Biomarkt, Markt, etc. |
| Zertifizierung | Bio, Demeter, Naturland, Bioland, Keine |
| Radius | 5 km / 10 km / 25 km / 50 km / Bundesland / DACH |
| Status | Jetzt geöffnet |
| Preisniveau | € / €€ / €€€ |
| Verifiziert | Nur verifizierte Einträge |
| Neu | Neu hinzugefügt (letzte 30 Tage) |

### Suchlogik-Empfehlung

- **Geo-First:** Standardmäßig nach Entfernung sortieren (PostGIS `<->` Operator)
- **Full-Text:** Suche nach Name, Ort, Produkt kombiniert (PostgreSQL `tsvector`)
- **Fuzzy Matching:** Tipp-Fehler tolerieren (pg_trgm)
- **Autocomplete:** Bei Orts- / Produktsuche
- **Kein Algorithmus-Blackbox:** Rangfolge transparent (Entfernung + Verifizierungsscore)

---

## 5. NEWS-FUNKTION

### Kategorien von relevanten News

| Typ | Beispiel |
|-----|---------|
| Neuer Anbieter | "Neuer Hofladen in München-Schwabing eröffnet" |
| Sortimentserweiterung | "Bio-Markt Essen bietet jetzt Rohmilchkäse" |
| Saisonal | "Wildfleisch-Saison 2025 beginnt — Standorte aktualisiert" |
| Regulatorisch | "Neue Rohmilch-Richtlinien in Österreich ab 2026" |
| Trend | "Demeter-Hofläden verzeichnen 40% mehr Kundschaft" |
| Warnung | "Rückruf: Rohmilch von Betrieb X" |
| Betreiber-Push | "Milchautomat Muster-Hof ab Freitag mit Rohmilchkäse" |

### Technische Umsetzung

- **RSS-Ingestion Pipeline:** Automatisierter Crawler, täglich
- **NLP-Klassifizierung:** Kategorisierung + Relevanz-Scoring
- **Geo-Tagging:** Jede News bekommt Geo-Referenz wenn möglich
- **Betreiber-Dashboard:** Direktes Publizieren von Betreiber-News (moderiert)
- **Push-Notifications:** Nutzer abonnieren Regionen / Produkte / Betriebe

---

## 6. BEWERTUNGEN UND QUALITÄTSWAHRNEHMUNG

### Problem mit einfachen Sterne-Bewertungen

- Sterne allein sagen nichts über Produktqualität aus
- Verwechslungsgefahr: schlechter Service ≠ schlechte Rohmilch-Qualität
- Risiko: Fake Reviews bei kleinen Betrieben gravierend

### Empfohlenes Bewertungsmodell

**Dimensionen:**
1. Produktqualität (1–5)
2. Frische / Verfügbarkeit (1–5)
3. Freundlichkeit / Service (1–5)
4. Sortiment-Vollständigkeit (1–5)
5. Preis-Leistung (1–5)

**Vertrauenssignale:**
- Bewertungen nur von verifizierten Käufern / Besuchern
- Anzeige: Anzahl Bewertungen + letztes Datum
- Betreiber kann antworten
- Review-Summary (KI-generiert): "Kunden loben besonders die Rohmilch-Qualität"

**Quellenvertrauensscore (intern):**
- Manuell verifiziert = 1.0
- OSM + ergänzt = 0.8
- Nur OSM = 0.6
- UGC unmoderiert = 0.3

---

## 6b. GOTTESNAHRUNG-TREND — DETAILANALYSE

**TikTok-Reichweite:**
- Hashtag aktiv in DACH 2024/2025
- Primäre Content-Ersteller: durchtrainierte Männer (20–35), Health-Influencer
- Typische Content-Formate: Rohmilch zapfen, Eier vom Biohof, Buchweizen-Pizza mit Rohmilchkäse, Wildfleisch grillen
- Medienpräsenz: Apotheken Umschau, Utopia, Watson, kraut&rüben — alle berichten kritisch aber aufmerksamkeitsstark

**Charakteristische Lebensmittel im Trend:**
- Rohmilch statt pasteurisierter Milch
- Bio-Eier vom Hof
- Weidebutter, Rohmilchkäse
- Wildfleisch, Innereien
- Rohhonig (ungefiltert, unerhitzt)
- Datteln als Süßungsmittel
- Knochenbrühe / Bone Broth
- Fermentiertes (Kefir, Sauerkraut)

**Kritik am Trend:**
- BfR warnt vor Keimbelastung in Rohmilch (Salmonellen, E.coli, EHEC, Listeria)
- Umweltaspekt: Tierische Produkte klimaintensiv
- Psychologisches Risiko: dogmatische Interpretation kann Orthorexie begünstigen
- Medien bezeichnen ihn als "gefährlich" → Primal Location muss neutral bleiben, kein Trend-Promoter sein

**Für Primal Location relevant:**
- App darf nicht als Gottesnahrung-Promoter wahrgenommen werden → Discovery-Tool, nicht Lifestyle-Manifesto
- Safety-Layer schützt vor Reputationsrisiko bei Rohmilch-Vorfällen
- Trend bringt neue Nutzer, die bisher nicht wussten wo sie kaufen sollen → primäre Zielgruppe

---

## 7. HEALTH & SAFETY

### Regulatorisch relevante Produkte — Detailanalyse

| Produkt | Risiko | Rechtslage DE | Rechtslage AT | Verfügbarkeit |
|---------|--------|--------------|--------------|--------------|
| Rohmilch | Salmonellen, E.coli, EHEC, Listeria | §17 Tier-LMHV: "vor dem Verzehr abkochen" Pflicht, nur ab Hof/Automat | Rohmilch-VO: verkauf nur am Tag+Folgetag | Weit verbreitet, 800+ Automaten DE |
| Vorzugsmilch | Wie Rohmilch | §18 Tier-LMHV: Kennzeichnung "Rohmilch", max. +8°C, 96h MHD | Eigene Regelung | Selten in Reformhaus/Bio |
| Rohes Fleisch / Hackfleisch | Keimbelastung | §16 Tier-LMHV: Warnhinweis Pflicht | Ähnlich | Metzger, Direktvermarkter |
| Wildfleisch | Trichinen (Wildschwein), BSE | Veterinärpflicht; max. 100km-Radius; max. 1 Jagdtag pro Abgabe | Ähnlich | Waldfleisch App (DE), Jäger direkt |
| Rohe Eier | Salmonellen | Kennzeichnungspflicht | Ähnlich | Weit verbreitet |
| Blut (Rind/Schwein) | Keime, kulturelle Hürde | Legal: frisch vom Metzger, online erhältlich (sippel-beef.de) | Ähnlich | Nischig, aber real verfügbar |
| Colostrum | Regulatorischer Graubereich | Kein einheitlicher Lebensmittelstandard | Ähnlich | Primär Supplement-Form |
| Organe/Innereien | Risikogruppen (Leber: Vit.A-Überdosis möglich) | Keine spezifische EU-Pflicht, normale Lebensmittel | Ähnlich | Selten im Handel, Metzger/Direktvermarkter |
| Knochen/Brühe | Gering | Keine besonderen Vorschriften | Ähnlich | Online, vereinzelt lokal |
| Rohhonig | Botulismus (nur Säuglinge) | Kennzeichnungspflicht "nicht für Säuglinge" | Ähnlich | Imker direkt, Wochenmarkt |

### Wildfleisch — Rechtliche Details DE (neu recherchiert)
- **100km-Radius-Regel:** Direktvermarktung nur innerhalb 100km vom Wohnort des Jägers oder Erlegungsort
- **Mengen-Limit:** Nur die Strecke eines Jagdtages ("kleine Mengen") darf direkt abgegeben werden
- **Veterinärpflicht:** Beim Wildschwein zwingend Trichinen-Untersuchung erforderlich
- **Für Primal Location:** Wildfleisch-Einträge müssen Hinweis auf Veterinärbescheinigung enthalten

### Safety-Warning-System (Pflicht in der App)

**Bei Suche nach "Rohmilch":**
> ⚠️ Rohmilch ist ein nicht pasteurisiertes Naturprodukt. Vor dem Verzehr abkochen. Nicht empfohlen für Kinder, Schwangere, ältere Personen und Immungeschwächte. (§17 Tier-LMHV)

**Bei Suche nach "Blut":**
> ℹ️ Die Verfügbarkeit von Blut als Lebensmittel ist regional sehr unterschiedlich geregelt. Bitte informiere dich über die lokale Rechtslage.

**Bei Suche nach "Wildfleisch":**
> ℹ️ Wildfleisch von Wildschweinen muss auf Trichinen untersucht sein. Achte auf die Veterinärbescheinigung des Anbieters.

**UI-Prinzip:**
- Warning erscheint als Modal beim ersten Aufruf der Kategorie
- Danach: Persistent als kleines Badge auf der Detailseite
- Nutzer kann "Verstanden" bestätigen → wird gespeichert (kein Re-Trigger bis Update)
- Texte seriös, neutral, nicht alarmistisch — informierend, nicht verbietend

---

## 8. TECHNOLOGIE — VERTIEFUNG

### Flutter vs. React Native 2025 — Entscheidung

| Kriterium | Flutter | React Native |
|-----------|---------|-------------|
| GitHub Stars | 170.000 | 121.000 |
| Performance (60/120Hz) | Bestes Ergebnis | Verbessert (Fabric+TurboModules) |
| Rendering | Eigene Engine (Impeller/Skia) — pixel-perfect | Native OS-Komponenten |
| UI-Konsistenz | Identisch auf iOS+Android | Plattform-spezifisch |
| Map-Performance | Sehr gut — flüssige Custom-Marker, Animationen | Gut, aber native bridge |
| Karten-Integration | flutter_map, google_maps_flutter | react-native-maps |
| Supabase-Integration | Offizieller Dart SDK (supabase_flutter) | Community JS-Client |
| Visuelle Anpassbarkeit | Vollständig (kein OS-Widget-Override nötig) | Eingeschränkt bei Custom-Design |
| Team-Anforderung | Dart (lernbar) | JavaScript/TypeScript |
| **Urteil für Primal Location** | **BEVORZUGT** | Zweite Wahl |

**Begründung Flutter-Entscheidung:**
- Primal Location ist visuell-intensiv (Karte, Custom Map Markers, Cards, Filterchips)
- Pixel-perfect identisches Look&Feel auf iOS und Android = Ein Design, kein Kompromiss
- Offizieller Supabase Dart SDK macht Backend-Integration direkt und sauber
- Impeller Rendering = keine Shader-Compilation-Stotter bei komplexen Animationen

### Supabase — Production-Readiness 2025/2026

- **Query-Performance:** Sub-50ms für indizierte Suchen (bestätigt 2025/2026)
- **Concurrent Connections:** 10.000+ Verbindungen im Realtime-Test
- **PostGIS Integration:** Offiziell dokumentiert, `<->` Operator für Nearest-Neighbor
- **Edge Functions:** Für Geo-relevante Personalisierung, nahe am Nutzer deploybar
- **Dart SDK (supabase_flutter):** Aktiv gepflegt, Flutter-Community stark
- **Limitierungen:** PostGIS-Spalten müssen manuell angelegt werden (kein Table-UI), SQL-Kenntnisse nötig
- **Alternative erwogen:** Firebase — abgelehnt, da Firestore keine echten Geo-Queries (kein Radius-Sort)

### ASO — App Store Optimization Erkenntnisse

- **70% aller App-Installs** kommen aus App Store Suche → Keywords sind kritisch
- **Google Play 2025:** Algorithmus bewertet jetzt Retention stärker als Install-Volumen
- **Google Guided Search:** Nutzer tippen Goals ("finde regionalen Hofladen") → KI kategorisiert
- **Ziel-Keywords (DE):**
  - Primär: "Hofladen finden", "Rohmilch kaufen", "Direktvermarkter App", "Bio Bauernhof Karte"
  - Sekundär: "Wildfleisch kaufen", "Milchautomat", "regionale Lebensmittel", "Gottesnahrung"
  - Long-tail: "Rohmilch Automat in meiner Nähe", "Bio Hofladen Österreich"
- **ASO-Tools:** AppTweak für Keyword-Research empfohlen (Multi-Language, DACH-Märkte)

## 9. APP-STORE UND PLATTFORM

### Apple App Store

**Kategorie:** Food & Drink oder Travel (je nach Positionierung)

**Relevante Guidelines:**
- Health-Claims müssen substanziiert sein — keine medizinischen Versprechen
- Klare Privacy Labels (Datenschutz-Nährwertkennzeichnung)
- Ab 2025: Pflicht zur Offenlegung von KI/Automatisierung
- Datenweitergabe an Dritte muss vorab Consent erfordern
- Keine verbotenen Inhalte — Rohmilch-Hinweis ist unbedenklich, solange sachlich

**Empfehlung:** App als "Food Discovery & Local Sourcing" positionieren. Keine Health-Claims. Safety-Warnings als Schutzmaßnahme, nicht als medizinischen Rat formulieren.

### Google Play Store

**Kategorie:** Food & Drink

**Besonderheiten:**
- Data Safety Section: Welche Daten werden gesammelt, warum, mit wem geteilt
- Standortdaten: Muss erklärt werden (Nutzung für Nearby-Search)
- Keine spezifischen Einschränkungen für Food Discovery Apps gefunden

**Empfehlung:** Datenschutz-Konzept früh ausarbeiten. Standortnutzung auf "Nur bei Nutzung der App" begrenzen.

### Permissions (minimal)

| Permission | Zweck |
|------------|-------|
| Location (When In Use) | Nearby-Search, Distanzanzeige |
| Push Notifications | News-Alerts, Betreiber-Updates |
| Camera (optional) | Foto bei Ort-Meldung |

**Keine** dieser Permissions braucht Background Location oder immer-an-Zugriff.

---

## 10. ZUSAMMENFASSUNG — KEY FINDINGS

### Markt
- **Waldfleisch App:** ~200.000 Downloads, Wildfleisch-Only, 5.000+ Jäger — größter Einzelkonkurrent, aber nur 1 Kategorie, kein DACH
- **Hofladen Finder App:** 24.000+ Einträge, aber unvollständige Daten, fehlende Features, keine Produktfilter — direkte Nutzerbeschwerden dokumentiert
- **farmshops.eu:** Breiteste Web-Karte, aber nur Web, keine UX, keine Produkttiefe
- **Denns Bio App:** Cashback von 4% auf 0,5% gesenkt — Nutzerfrust hoch, kein Direktvermarkter-Discovery
- **GetRawMilk.com / RealMilk.com:** Notlösungen, englischsprachig, kein DACH-Fokus
- **Niemand hat das Gesamtpaket.** Primal Location ist die erste Premium-App in diesem Segment.

### Nutzerschmerzen (Community-Research)
- Rohmilchautomat nicht in App auffindbar (4 vor Ort, keiner in App)
- Innereien/Organe nur in türkischen/osteuropäischen Märkten ohne Premium-Herkunft
- Kein digitaler Imker-Finder für Rohhonig
- Expats ohne Deutschkenntnisse können Rohmilch kaum finden
- Alle bestehenden Apps leiden am Daten-Henne-Ei-Problem → kuratierter Seed-Datensatz ist Pflicht

### Trend
- "Gottesnahrung" ist ein aktiver TikTok-Megatrend (DACH, 2024/2025) — Apotheken Umschau, Utopia, Watson berichten
- Primäre Nutzer: gesundheitsbewusste Erwachsene 20–40, affin für echte Lebensmittel
- App darf kein "Gottesnahrung-Promoter" sein → Discovery-Tool, neutral, datenbasiert
- Safety-Layer ist sowohl rechtlich als auch gesellschaftlich erwartet

### Produktverfügbarkeit — Discovery-Gap
- **HOCH:** Rohmilch (Automat nicht auffindbar), Innereien (kein Premium-Kanal), Rohhonig (kein Finder), Colostrum (kein lokaler Kanal), Knochen/Brühe (nur online)
- **MITTEL:** Wildfleisch (Waldfleisch App DE), Rohmilchkäse, Fermentiertes

### Daten
- OSM `shop=farm` + `vending=milk`: Grundlage für ~500 Seed-Locations
- milchautomaten-direktvermarkter.de: 800+ Automat-Standorte → Import-Kandidat
- GetRawMilk.com: 6.000+ Listings weltweit, DACH manuell verifizierbar
- Demeter / Bioland / Naturland: Kein API → manuelle Kuratierung / Partnerschaft nötig
- Google Places: Ergänzung (Fotos/Ratings), nicht Primärquelle

### Technologie
- **Flutter:** Klarer Gewinner (170K GitHub Stars, Impeller Engine, pixel-perfect Cross-Platform)
- **Supabase + PostGIS:** Sub-50ms, 10K+ Connections, Dart SDK, Production-ready 2025/2026
- **Firebase:** Abgelehnt — kein echter Geo-Radius-Sort in Firestore
- **Spot App** (Flutter + Supabase + PostGIS) als Community-Referenzcase

### Legal / Safety
- Rohmilch DE: §17 Tier-LMHV → "vor dem Verzehr abkochen" — Pflichthinweis in der App
- Rohmilch AT: Rohmilch-Verordnung, Abgabe nur Tag+Folgetag
- Hackfleisch: §16 Tier-LMHV → Warnhinweis Pflicht
- Wildfleisch: 100km-Radius, Trichinentest bei Wildschwein Pflicht
- Blut: Legal verfügbar (Metzger, sippel-beef.de), länderspezifisch prüfen
- Colostrum: Kein einheitlicher EU-Lebensmittelstandard → als Supplement, nicht als Heilmittel kennzeichnen

### App Store / ASO
- Keine Verbote für Food Discovery Apps
- Health-Claims vermeiden, Safety-Warnings sachlich formulieren
- Google Play 2025: Retention > Install-Volumen → App-Qualität ist ASO-Faktor
- ASO-Keywords: "Hofladen finden", "Rohmilch kaufen", "Direktvermarkter App", "Bio Bauernhof Karte"
- 70% aller App-Installs kommen aus Store-Suche → Keywords sind kritisch

---

*Primal Location Phase 1 — Abgeschlossen April 2026 (v2 — erweitert)*
