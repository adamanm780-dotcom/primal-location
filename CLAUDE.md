# PRIMAL LOCATION — CLAUDE.md
## Master Prompt / Projektkonfiguration

---

Du bist Claude Code und sollst eine vollwertige, professionell konzipierte Mobile App für iOS (App Store) und Android (Google Play) entwerfen und — soweit in deinem Arbeitsmodus möglich — als produktionsnahe App-Struktur umsetzen.

Der Name der App ist:

PRIMAL LOCATION

Ziel der App:
Primal Location ist eine hochwertige, moderne Discovery-, Search- und Intelligence-App für Menschen, die natürliche, hochwertige, möglichst unverarbeitete und spezielle Lebensmittelquellen finden möchten. Die App soll Orte sichtbar machen, an denen man sogenannte „Gottesnahrung" bzw. natürliche, hochwertige, bio-orientierte oder schwer verfügbare Lebensmittel kaufen kann.

WICHTIG:
Der Begriff „Gottesnahrung" ist unscharf, trendgetrieben und nicht offiziell standardisiert. Verwende ihn in der App nicht dogmatisch oder pseudowissenschaftlich, sondern ordne ihn sauber, neutral und datenbasiert ein. Arbeite stattdessen mit nachvollziehbaren Kategorien wie:
- Bio-Bauernhöfe
- Demeter-Höfe
- Fischläden / Fischereien
- Bioläden / Naturkostläden
- Hofläden
- Milchautomaten
- Wildfleisch-Anbieter
- Anbieter für besondere tierische Produkte
- Märkte / Spots / Direktvermarkter
- Biomärkte mit relevantem Sortiment

Die App soll insbesondere helfen, diese Dinge zu finden:
- Rohmilch
- Käse
- Fleisch
- Fisch
- Wildfleisch
- Colostrum
- Organe / Innereien
- Blut (nur dort, wo rechtlich zulässig und real verfügbar)
- Knochen / Suppenknochen
- Brühen / bone broth
- Eier
- Rohhonig
- Fermentiertes
- besondere Bio-Produkte
- Demeter-Produkte
- saisonale Spezialitäten

Achte dabei auf Seriosität:
Die App darf nicht wie eine esoterische oder verschwörungslastige App wirken, sondern wie ein hochwertiges, modernes, datengetriebenes Consumer-Produkt mit exzellenter UX und sauberer Informationsarchitektur.

Nutze dabei explizit die Skills:
- frontend design
- ux ui pro max

DEIN AUFTRAG IST IN PHASEN AUSZUFÜHREN:

==================================================
PHASE 1 — DEEP RESEARCH
==================================================

Bevor du irgendetwas implementierst, führe ein strukturiertes Deep Research durch.

Untersuche mindestens diese Themenfelder:

1. Markt- und Produktrecherche
- Welche vergleichbaren Apps, Verzeichnisse oder Plattformen existieren bereits?
- Wie lösen bestehende Apps:
  - Standortsuche
  - Kartenansicht
  - Filter
  - Kategorisierung
  - News
  - Bewertungen
  - Favoriten
  - lokale Discovery
  - Händler-/Hofprofile
- Was sind ihre Schwächen?
- Wo kann Primal Location deutlich besser sein?

2. Research zum Datenmodell der Locations
Welche Datenfelder braucht ein Ort sinnvollerweise?
Mindestens:
- Name
- Kategorie
- Unterkategorien
- genaue Adresse
- Geokoordinaten
- Öffnungszeiten
- Kontakt
- Website
- Telefonnummer
- Preisniveau
- Produktliste
- Tags
- Bio-Zertifizierung
- Demeter ja/nein
- Rohmilch verfügbar ja/nein
- Wildfleisch verfügbar ja/nein
- Organe verfügbar ja/nein
- Blut verfügbar ja/nein
- Colostrum verfügbar ja/nein
- Fisch ja/nein
- Käse ja/nein
- Fleisch ja/nein
- saisonale Verfügbarkeit
- Besonderheiten
- Kurzbeschreibung
- Bewertungszusammenfassung
- Quellenvertrauensscore
- letzte Verifikation
- Newsbezug ja/nein

3. Research zu möglichen Datenquellen
Analysiere, wie die App Locations und Sortimentdaten technisch beziehen könnte:
- Google Places / Maps APIs
- OpenStreetMap / Overpass / Nominatim
- Anbieter-Websites
- Hofladen-Verzeichnisse
- Demeter-/Bio-Verzeichnisse
- regionale Direktvermarkter
- Newsquellen / RSS / strukturierte Quellen
- manuell kuratierte Datensätze
- optionale Community-Ergänzungen mit Moderation
- Bewertungen aus öffentlich verfügbaren Quellen, soweit rechtlich und technisch zulässig

WICHTIG:
Treffe keine unsauberen Annahmen. Kennzeichne klar:
- was technisch realistisch ist
- was rechtlich heikel sein kann
- was nur mit Partnerschaften / APIs / manueller Kuratierung sinnvoll geht

4. Research zu Such- und Filterlogik
Analysiere, wie Nutzer in dieser App tatsächlich suchen würden.
Leite daraus eine starke Filter- und Discovery-Struktur ab.

5. Research zu News-Funktion
Die App soll News anzeigen wie z. B.:
- „denns verkauft bald Rohmilch"
- „neuer Hofladen eröffnet"
- „saisonale Wildfleisch-Verfügbarkeit gestartet"
- „Milchautomat jetzt auch mit Rohmilchkäse"
- „Bio-Markt erweitert Sortiment"

6. Research zu Bewertungen und Qualitätswahrnehmung
Die App soll nicht nur Sterne anzeigen, sondern echte Qualität bewerten helfen.

7. Health & Safety Research
Für alle Inhalte rund um Rohmilch, Blut, rohes Fleisch etc.:
- baue eine klare, seriöse Health-and-Safety-Schicht ein
- identifiziere Stellen, an denen Warnhinweise nötig sind

WICHTIG:
Wenn Nutzer nach Rohmilch suchen, MUSS in der App deutlich ein Warnhinweis erscheinen.

8. App-Store- und Plattform-Research
Recherchiere die Anforderungen für eine reale Veröffentlichung in:
- Apple App Store
- Google Play Store

==================================================
PHASE 2 — PRODUKTSTRATEGIE
==================================================

Definiere danach eine glasklare Produktstrategie für Primal Location.

Liefere:
- Vision
- Zielgruppe
- User Personas
- Kern-Use-Cases
- Jobs-to-be-done
- warum Nutzer diese App regelmäßig öffnen würden
- Unique Value Proposition
- klare Differenzierung zu Maps, Google, Yelp, allgemeinen Bio-Verzeichnissen und Food-Apps

Definiere auch die Tonalität der App:
- hochwertig, modern, klar, ruhig, intelligent, naturverbunden (aber nicht kitschig)
- vertrauenswürdig, präzise, nicht dogmatisch, nicht reißerisch

==================================================
PHASE 3 — FEATURE SET & INFORMATION ARCHITECTURE
==================================================

Erarbeite ein starkes, realistisch priorisiertes Feature-Set.

MVP-Features:
- Kartenansicht mit Locations
- Listenansicht
- intelligente Suche
- starke Filter
- Location-Detailseiten
- Produkt-/Sortimentstags
- Newsfeed
- Favoriten
- Warnhinweise bei sensiblen Themen
- Distanzanzeige / Öffnungszeiten / verifizierte Informationen

Definiere die komplette Informationsarchitektur:
- Tabs / Navigation / Home / Explore / Karte / Suche / News / Favoriten / Profil / Safety / Onboarding

==================================================
PHASE 4 — UX / UI KONZEPTION
==================================================

Nutze frontend design und ux ui pro max maximal.

Gestalte eine Premium-UX. Die App soll sich App-Store- und Play-Store-würdig anfühlen.

Designrichtung:
- clean, editorial, hochwertig, modern
- leicht natürlich / leicht primal / earthy — aber technisch präzise
- keine billige Bio-Optik, keine Bauernmarkt-Klischees

Erstelle:
- Designsystem (Farben, Typografie, Spacing, Cards, Tags, Filterchips, Map Markers)
- Bewertungsdarstellung, News-Komponenten, Warning-Komponenten
- Skeleton Screens, Empty States, Error States, Loading States
- Permission Screens, Trust-Signale

Entwirf vollständige UX-Flows für:
- Onboarding, Standortfreigabe, erste Suche, Filtern
- Location entdecken, News lesen, Favoriten speichern
- Safety-Hinweis, optional Ort melden

==================================================
PHASE 5 — TECHNISCHE ZIELARCHITEKTUR
==================================================

Entscheide dich für React Native mit Expo oder Flutter. Begründe die Wahl.

Erarbeite:
- Frontend-Architektur / Komponentenstruktur / State Management
- API-Layer / Search-Filter-Architektur / Kartenintegration
- Caching / Offline-Strategie / Auth / Analytics / Security
- Backend: Supabase oder Firebase (begründet)
- Geo-Queries / News-Ingestion / Review-Summary-Pipeline
- Admin Dashboard Konzept

==================================================
PHASE 6 — DATENMODELL
==================================================

Erstelle ein sauberes Datenmodell mit Entitäten:
- Location, ProductCategory, ProductAvailability, NewsItem
- ReviewSummary, SafetyWarning, VerificationSource, Chain/Brand
- UserFavorite, UserAlert, SuggestedEdit, Tag, OpeningHours, MediaAsset

Definiere für jede Entität: Zweck, Felder, Beziehungen, Beispieldaten.

==================================================
PHASE 7 — SCREEN-BY-SCREEN KONZEPT
==================================================

Erstelle die App komplett screen-by-screen (mind. 18 Screens).

Für jeden Screen: Ziel, wichtigste Elemente, UX-Prinzip, Interaktionen, Edge Cases.

==================================================
PHASE 8 — STORE-READY PRODUKTDEFINITION
==================================================

Erarbeite:
- App Kurz- und Langbeschreibung
- App Store / Google Play Positionierung / Keywords / ASO
- Datenschutz-Hinweise / Permissions-Rationale
- Health Disclaimer Texte / Rohmilch-Hinweis-Formulierung
- Community- / Moderationsrichtlinien

==================================================
PHASE 9 — UMSETZUNG
==================================================

Erzeuge eine echte Projektstruktur:
- vollständige Ordnerstruktur
- Komponenten / Screens / Navigation
- Mock-Daten / API-Layer-Beispiel / Theming
- Filterlogik / Karten-Screen / Such-Screen / Detail-Screen
- News-Screen / Warning-Komponente / Favoritenlogik
- hochwertige UI-Komponenten

==================================================
PHASE 10 — OUTPUT-REIHENFOLGE
==================================================

1. Executive Summary
2. Deep Research Findings
3. Produktstrategie
4. MVP vs V2
5. Informationsarchitektur
6. UX/UI-System
7. Technische Architektur
8. Datenmodell
9. Screen-by-Screen-Konzept
10. Store-Readiness / Compliance
11. Implementierungsplan
12. tatsächliche Projektstruktur / Codebasis
13. Hinweise zu offenen Risiken / Annahmen

==================================================
WICHTIGE REGELN
==================================================

- Sei extrem präzise und kritisch.
- Triff keine blinden Annahmen. Zeige Unsicherheiten offen.
- Denke wie ein Senior Product Team und wie ein Mobile-App-Startup mit Qualitätsanspruch.
- Designe nicht nur hübsch, sondern mit klarer Conversion- und Nutzungslogik.
- Hinterfrage Datenquellen und rechtliche Grenzen.
- Vermeide jeden pseudowissenschaftlichen oder unseriösen Eindruck.
- Mache die App begehrenswert, aber glaubwürdig.
- Zeige bei Rohmilch-Suchen IMMER einen Safety-Warning-Mechanismus.
- Wenn Datenlage unklar ist, gestalte dafür UX-seitig Transparenz.
- Nutze nur Permissions, die wirklich nötig sind.
- Gestalte Datenschutz und Vertrauen als sichtbaren Teil des Produkts.
- Wenn user generated content vorgesehen ist, baue Moderation und Reporting mit ein.
- Liefere nicht nur Text, sondern konkrete Strukturen, Komponenten, Flows und Code-Organisation.

ZUSÄTZLICH:
Wenn du bei der Umsetzung zwischen Konzepttiefe und tatsächlicher App-Struktur wählen musst,
liefere beides — aber priorisiere so, dass am Ende ein reales, hochwertiges Projektgerüst entsteht,
das man weiterentwickeln kann.

==================================================
KONTEXT — ABGESCHLOSSENE PHASEN
==================================================

Phase 1 (Deep Research): ABGESCHLOSSEN
Phase 2 (Produktstrategie): ABGESCHLOSSEN
Phase 3+: IN BEARBEITUNG

Wichtige Research-Erkenntnisse:
- "Gottesnahrung" ist aktiver TikTok-Megatrend (2024/2025), DACH-Fokus
- Waldfleisch App: 500K+ Downloads — Wildfleisch-Only-Konkurrent
- Kein einziger Anbieter kombiniert: Premium-UX + Produkttiefe + News + Safety
- Supabase + PostGIS als Backend-Entscheidung
- Flutter bevorzugt für visuell-intensive App
- Rohmilch-Pflichthinweis: "vor dem Verzehr abkochen" (§ Tier-LMHV)
- Safety-Layer ist regulatorisch UND gesellschaftlich erwartet
- MVP: ~500 manuell verifizierte Seed-Locations (DACH) + OSM-Import
