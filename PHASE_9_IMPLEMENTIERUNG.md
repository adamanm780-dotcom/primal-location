# PHASE 9 — IMPLEMENTIERUNG
## Primal Location — Flutter Projektgerüst

**Status:** ABGESCHLOSSEN  
**Stack:** Flutter 3.x · Supabase · Riverpod 2 · GoRouter · flutter_map  
**Modus:** Mock-Daten aktiv (kein Backend nötig zum Entwickeln)

---

## Projektstruktur

```
primal-location/
├── pubspec.yaml                       # Alle Dependencies
├── analysis_options.yaml              # Linting-Regeln
└── lib/
    ├── main.dart                      # Entry point (Hive, Supabase init)
    ├── app.dart                       # MaterialApp.router + Theme
    │
    ├── core/
    │   ├── constants/
    │   │   └── app_constants.dart     # Supabase-Keys, Cache-TTLs, Map-URLs
    │   ├── theme/
    │   │   ├── tokens.dart            # PrimalColors, PrimalSpacing, PrimalRadius, PrimalDuration, PrimalShadows
    │   │   ├── text_styles.dart       # PrimalTextStyles (DM Serif / DM Sans / DM Mono)
    │   │   └── app_theme.dart         # PrimalTheme.light() → ThemeData
    │   └── router/
    │       ├── app_router.dart        # GoRouter + ShellRoute + redirect
    │       └── app_router.g.dart      # Generated provider stub
    │
    ├── data/
    │   ├── models/
    │   │   ├── location.dart          # Location model + fromJson/toJson
    │   │   ├── location_filters.dart  # LocationFilters + copyWith + toggle
    │   │   ├── news_item.dart         # NewsItem + NewsCategory
    │   │   └── product_category.dart  # LocationCategory + ProductTag + TrustLevel enums
    │   ├── mock/
    │   │   ├── mock_locations.dart    # 10 DACH-Seed-Locations (real coordinates)
    │   │   └── mock_news.dart         # 6 Mock-News-Items
    │   └── repositories/
    │       ├── location_repository.dart  # Supabase RPC + Mock-Fallback
    │       └── news_repository.dart      # Supabase + Mock-Fallback
    │
    ├── providers/
    │   ├── location_provider.dart     # userPosition, nearbyLocations, locationDetail, search
    │   ├── filter_provider.dart       # FilterNotifier + StateNotifierProvider
    │   ├── favorites_provider.dart    # FavoritesNotifier (Hive-persisted)
    │   └── news_provider.dart         # latestNews, newsDetail, locationNews
    │
    ├── widgets/                       # Shared UI components
    │   ├── safety_warning_card.dart   # SafetyWarningCard + SafetyAcknowledgeModal
    │   ├── filter_bottom_sheet.dart   # FilterBottomSheet (DraggableScrollable)
    │   ├── location_card.dart         # LocationCard + alle Sub-Widgets
    │   └── bottom_nav_shell.dart      # BottomNavShell + _PrimalBottomNav
    │
    └── features/
        ├── onboarding/
        │   └── onboarding_screen.dart  # 4-Page PageView + Dots + CTA
        ├── discover/
        │   └── discover_screen.dart    # SliverAppBar + SearchBar + CategoryBar + List
        ├── map/
        │   └── map_screen.dart         # FlutterMap + Marker + PreviewCard
        ├── location_detail/
        │   └── location_detail_screen.dart  # Alle 15 Detail-Elemente
        ├── search/
        │   └── search_screen.dart      # TextField + SuggestionChips + Results
        ├── news/
        │   ├── news_screen.dart        # Highlights (horizontal) + List
        │   └── news_detail_screen.dart # Full article + linked location
        ├── favorites/
        │   └── favorites_screen.dart   # Saved locations + clear all
        └── profile/
            └── profile_screen.dart     # Stats + Menu + Legal footer
```

**Gesamt: 30 Dart-Dateien**

---

## Mock-Daten: 10 Seed-Locations

| ID | Name | Kategorie | Ort | Besonderheit |
|----|------|-----------|-----|-------------|
| loc_001 | Biolandhof Müller | Bio-Bauernhof | Freising, DE | Rohmilch, Käse, Eier |
| loc_002 | Milchautomat Gutshof Ehrensberger | Milchautomat | Holzkirchen, DE | 24h Rohmilch |
| loc_003 | Jäger & Direkt Brunner | Wildfleisch | Salzburg, AT | Innereien, Blut |
| loc_004 | Demeter-Hof Sonnenblick | Demeter-Hof | Freiburg, DE | Honig, Demeter |
| loc_005 | Hofladen Kreuzerhof | Hofladen | Wien, AT | Fleisch, Käse |
| loc_006 | Rohmilch-Station Bioland | Milchautomat | Zürich, CH | Bioland, CH |
| loc_007 | Fischhof Seewirt | Fischhof | Meersburg, DE | Bodenseefisch |
| loc_008 | Alpenglühen Jagd & Direktverkauf | Jagdhof | Innsbruck, AT | Rotwild, Gams |
| loc_009 | Hofkäserei Rottaler | Käserei | Passau, DE | Rohmilchkäse |
| loc_010 | Bauernmarkt Kollwitzplatz | Wochenmarkt | Berlin, DE | Sa+Do Markt |

---

## Aktivierte Features

### ✅ Vollständig implementiert
- Onboarding (4 Screens, PageView, SharedPrefs)
- Discover Screen (SliverAppBar, Suche, Kategorie-Quickfilter, Liste, Skeleton)
- Map Screen (FlutterMap + OSM, Marker, Marker-Tap → Preview Card)
- Location Detail (15 Elemente: Hero, Kategorie, Name, Adresse, Distanz, Open-Status, Safety-Warnings, Beschreibung, Produkt-Tags, Öffnungszeiten, Kontakt, Trust-Badge, Mini-Map, Bottom-CTA)
- Search Screen (Auto-Focus, Suggestion Chips, Live-Suche)
- News Screen (Highlight-Cards horizontal, Regular-List)
- News Detail (Full-Article, Linked Location, Source Link)
- Favoriten Screen (Hive-Persistenz, Clear All)
- Profil Screen (Stats, Menu, Health-Info, Datenquellen, Legal Footer)
- Safety Warning Card (Pflichttext Rohmilch §17 Tier-LMHV)
- Safety Acknowledge Modal (einmalige Einblendung)
- Filter Bottom Sheet (DraggableScrollable, alle Filter, Reset)
- Bottom Nav Shell (GoRouter ShellRoute, AnimatedSwitcher)
- Design System (alle Tokens: Colors, Spacing, Radius, Duration, Shadows)
- Typography (DM Serif Display + DM Sans + DM Mono)
- GoRouter (ShellRoute, Deep-Links, Onboarding-Redirect)
- Riverpod Providers (FilterNotifier, FavoritesNotifier + Hive, nearbyLocations, search, news)
- Mock Data Layer (10 Locations + 6 News, kein Backend nötig)
- Repository Pattern (useMockData Flag → sofort auf Supabase umschaltbar)

### 🔜 V2 (nicht im MVP-Scope)
- Auth / User-Accounts
- Bewertungen & Reviews
- Foto-Upload
- Ort-melden Flow (Formular)
- Push Notifications
- Offline-Cache (Hive vollständig nutzen)
- Admin Dashboard

---

## Supabase-Anbindung aktivieren

In `lib/core/constants/app_constants.dart`:
```dart
static const supabaseUrl = 'https://YOUR_PROJECT.supabase.co';
static const supabaseAnonKey = 'YOUR_ANON_KEY';
```

In `lib/data/repositories/location_repository.dart`:
```dart
LocationRepository(useMockData: false)
```

In `lib/providers/location_provider.dart`:
```dart
LocationRepository(useMockData: false)
```

Die SQL-Migrationen befinden sich in PHASE_5_TECHNISCHE_ARCHITEKTUR.md.  
Die RPC-Funktion `get_nearby_locations` ist in Phase 5 definiert.

---

## Fonts einbinden

Google Fonts CDN oder lokal in `assets/fonts/`:
- `DMSerifDisplay-Regular.ttf`
- `DMSerifDisplay-Italic.ttf`
- `DMSans-Regular.ttf`, `DMSans-Medium.ttf`, `DMSans-SemiBold.ttf`, `DMSans-Bold.ttf`
- `DMMono-Regular.ttf`, `DMMono-Medium.ttf`

Alle DM-Fonts sind kostenlos auf [fonts.google.com](https://fonts.google.com).

---

## Nächste Schritte

1. `flutter pub get` — Dependencies installieren
2. `dart run build_runner build` — Riverpod-Generator laufen lassen
3. Fonts in `assets/fonts/` ablegen
4. `flutter run` — App im Simulator starten (Mock-Daten laufen sofort)
5. Supabase-Projekt anlegen → SQL-Migrationen aus Phase 5+6 einspielen
6. `useMockData = false` → auf echte Daten umschalten

---

*Primal Location Phase 9 — Flutter-Projektgerüst vollständig*
