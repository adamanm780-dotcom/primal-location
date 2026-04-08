# PRIMAL LOCATION — Phase 5: Technische Architektur
## Stand: April 2026

---

## 1. TECH-STACK ENTSCHEIDUNG (FINAL)

| Schicht | Technologie | Begründung |
|---------|------------|-----------|
| **Frontend** | Flutter 3.x (Dart) | Pixel-perfect Cross-Platform, Impeller Engine, bester Map-Performance, offizieller Supabase Dart SDK |
| **Backend** | Supabase (PostgreSQL 15 + PostGIS) | Sub-50ms Geo-Queries, Row Level Security, Dart SDK, Realtime, Edge Functions, Auth |
| **Datenbank** | PostgreSQL 15 + PostGIS Extension | `ST_DWithin` + `<->` für Geo-Nearby, `tsvector` für Volltextsuche, `pg_trgm` für Fuzzy |
| **Karte** | flutter_map + OpenStreetMap Tiles (oder Mapbox GL) | OSM kostenlos, Mapbox für Custom Map Style |
| **State Management** | Riverpod 2.x | Type-safe, async-first, testbar, keine Boilerplate |
| **Navigation** | GoRouter | Deep-Linking, URL-basiert, Nested Navigation |
| **Lokaler Storage** | Hive 2.x + SharedPreferences | Favoriten (Hive), Safety-Modal-State (SharedPreferences) |
| **News-Ingestion** | Supabase Edge Functions + CRON | RSS-Parser läuft serverside, täglich |
| **Hosting** | Supabase Cloud (Pro Plan) | Managed PostgreSQL, Auto-Backups, EU-Region (Frankfurt) |
| **CI/CD** | GitHub Actions → Fastlane | Automatisierter Build + Store Deployment |
| **Monitoring** | Supabase Dashboard + Sentry | DB-Performance + Flutter Crash-Reporting |

### Warum nicht Firebase?
- Firestore hat keinen nativen Geo-Radius-Sort (`ST_DWithin` Äquivalent)
- Firestore-Queries für komplexe Multi-Filter (Produkt + Zertifizierung + Radius) unhandlich
- PostgreSQL ist deutlich mächtiger für strukturierte Daten + Volltextsuche

### Warum nicht React Native?
- Flutter Impeller Engine = flüssigere Custom-Map-Marker-Animationen
- Offizieller `supabase_flutter` Dart SDK vs. Community JS-Client
- Pixel-perfect gleiches UI auf iOS + Android (eine Codebasis, kein Kompromiss)

---

## 2. FLUTTER PROJEKT-STRUKTUR

```
primal_location/
├── lib/
│   ├── main.dart
│   ├── app.dart                          # MaterialApp + GoRouter setup
│   │
│   ├── core/
│   │   ├── theme/
│   │   │   ├── tokens.dart               # PrimalColors, PrimalSpacing, PrimalRadius
│   │   │   ├── text_styles.dart          # PrimalTextStyles (DM Serif + DM Sans + DM Mono)
│   │   │   └── app_theme.dart            # ThemeData light + dark
│   │   ├── router/
│   │   │   └── app_router.dart           # GoRouter routes + deep links
│   │   ├── supabase/
│   │   │   └── supabase_client.dart      # Supabase.initialize()
│   │   ├── constants/
│   │   │   ├── app_constants.dart        # Radius-Defaults, Limits
│   │   │   └── safety_constants.dart     # Safety-Warning Texte
│   │   └── utils/
│   │       ├── geo_utils.dart            # Distanz-Formatierung, Koordinaten
│   │       └── date_utils.dart           # Öffnungszeiten-Parser
│   │
│   ├── data/
│   │   ├── models/
│   │   │   ├── location.dart             # Location Model + fromJson
│   │   │   ├── news_item.dart            # NewsItem Model
│   │   │   ├── product_tag.dart          # ProductTag Enum
│   │   │   ├── location_category.dart    # LocationCategory Enum
│   │   │   └── opening_hours.dart        # OpeningHours Model
│   │   │
│   │   ├── repositories/
│   │   │   ├── location_repository.dart  # Interface
│   │   │   ├── news_repository.dart      # Interface
│   │   │   └── favorites_repository.dart # Interface
│   │   │
│   │   └── datasources/
│   │       ├── remote/
│   │       │   ├── location_remote_datasource.dart  # Supabase queries
│   │       │   └── news_remote_datasource.dart
│   │       └── local/
│   │           ├── favorites_local_datasource.dart  # Hive
│   │           └── preferences_datasource.dart      # SharedPreferences
│   │
│   ├── domain/
│   │   ├── usecases/
│   │   │   ├── get_nearby_locations.dart
│   │   │   ├── get_location_detail.dart
│   │   │   ├── search_locations.dart
│   │   │   ├── filter_locations.dart
│   │   │   ├── get_news_feed.dart
│   │   │   ├── toggle_favorite.dart
│   │   │   └── submit_location_report.dart
│   │   └── entities/
│   │       └── (mirrors models, optional wenn thin layer)
│   │
│   ├── providers/
│   │   ├── location_providers.dart       # Riverpod: nearbyLocations, locationDetail
│   │   ├── map_providers.dart            # Riverpod: mapState, activeFilters
│   │   ├── news_providers.dart           # Riverpod: newsFeed
│   │   ├── favorites_providers.dart      # Riverpod: favoriteIds, toggleFavorite
│   │   ├── search_providers.dart         # Riverpod: searchQuery, searchResults
│   │   └── safety_providers.dart         # Riverpod: confirmedSafetyWarnings
│   │
│   ├── features/
│   │   ├── onboarding/
│   │   │   ├── screens/
│   │   │   │   ├── welcome_screen.dart
│   │   │   │   ├── location_permission_screen.dart
│   │   │   │   └── product_preference_screen.dart
│   │   │   └── widgets/
│   │   │       └── onboarding_progress_dots.dart
│   │   │
│   │   ├── discover/
│   │   │   ├── screens/
│   │   │   │   └── discover_screen.dart
│   │   │   └── widgets/
│   │   │       ├── quick_filter_chips.dart
│   │   │       ├── location_card.dart          # Horizontal scroll card
│   │   │       ├── section_header.dart
│   │   │       └── category_grid.dart
│   │   │
│   │   ├── map/
│   │   │   ├── screens/
│   │   │   │   └── map_screen.dart
│   │   │   └── widgets/
│   │   │       ├── primal_map.dart             # flutter_map wrapper
│   │   │       ├── location_marker.dart        # Custom SVG marker
│   │   │       ├── marker_cluster_layer.dart
│   │   │       ├── map_search_bar.dart
│   │   │       ├── filter_sheet.dart           # Bottom sheet
│   │   │       ├── location_preview_card.dart  # Bottom preview on marker tap
│   │   │       └── search_area_button.dart
│   │   │
│   │   ├── news/
│   │   │   ├── screens/
│   │   │   │   └── news_screen.dart
│   │   │   └── widgets/
│   │   │       ├── news_card.dart
│   │   │       ├── hero_news_card.dart
│   │   │       └── news_type_chip.dart
│   │   │
│   │   ├── favorites/
│   │   │   ├── screens/
│   │   │   │   └── favorites_screen.dart
│   │   │   └── widgets/
│   │   │       └── favorite_list_item.dart
│   │   │
│   │   ├── location_detail/
│   │   │   ├── screens/
│   │   │   │   └── location_detail_screen.dart
│   │   │   └── widgets/
│   │   │       ├── product_tag_list.dart
│   │   │       ├── opening_hours_table.dart
│   │   │       ├── safety_warning_banner.dart  # Inline
│   │   │       ├── verification_badge.dart
│   │   │       ├── cert_badge_row.dart
│   │   │       └── contact_action_buttons.dart
│   │   │
│   │   ├── search/
│   │   │   ├── screens/
│   │   │   │   └── search_screen.dart
│   │   │   └── widgets/
│   │   │       ├── search_result_item.dart
│   │   │       └── recent_searches.dart
│   │   │
│   │   ├── profile/
│   │   │   ├── screens/
│   │   │   │   └── profile_screen.dart
│   │   │   └── widgets/
│   │   │       ├── settings_section.dart
│   │   │       └── safety_info_tile.dart
│   │   │
│   │   └── report/
│   │       ├── screens/
│   │       │   └── report_location_screen.dart
│   │       └── widgets/
│   │           └── location_picker_map.dart
│   │
│   └── shared/
│       ├── widgets/
│       │   ├── primal_button.dart          # Primary / Secondary / Text Button
│       │   ├── primal_chip.dart            # FilterChip / StatusChip / CertChip
│       │   ├── primal_tag.dart             # Product Tag
│       │   ├── safety_modal.dart           # Bottom Sheet Safety Warning
│       │   ├── skeleton_loader.dart        # Shimmer Skeleton
│       │   ├── empty_state.dart
│       │   ├── error_state.dart
│       │   ├── primal_toast.dart
│       │   └── bottom_nav_bar.dart
│       └── extensions/
│           ├── context_extensions.dart     # theme shorthand
│           └── string_extensions.dart
│
├── assets/
│   ├── fonts/
│   │   ├── DMSerifDisplay-Regular.ttf
│   │   ├── DMSans-300.ttf
│   │   ├── DMSans-400.ttf
│   │   ├── DMSans-500.ttf
│   │   ├── DMSans-700.ttf
│   │   ├── DMMono-Regular.ttf
│   │   └── DMMono-Medium.ttf
│   ├── icons/
│   │   ├── markers/
│   │   │   ├── marker_hofladen.svg
│   │   │   ├── marker_milchautomat.svg
│   │   │   ├── marker_metzger.svg
│   │   │   ├── marker_fischerei.svg
│   │   │   ├── marker_markt.svg
│   │   │   └── marker_imker.svg
│   │   └── categories/
│   │       └── (Kategorie-Icons 48px)
│   └── images/
│       ├── onboarding_1.svg
│       ├── onboarding_2.svg
│       ├── empty_map.svg
│       └── empty_favorites.svg
│
├── test/
│   ├── unit/
│   │   ├── repositories/
│   │   └── usecases/
│   ├── widget/
│   │   ├── location_card_test.dart
│   │   └── filter_sheet_test.dart
│   └── integration/
│       └── geo_search_test.dart
│
├── pubspec.yaml
└── supabase/
    ├── migrations/
    │   ├── 001_initial_schema.sql
    │   ├── 002_postgis_setup.sql
    │   ├── 003_rls_policies.sql
    │   └── 004_indexes.sql
    └── functions/
        ├── news-ingestion/
        │   └── index.ts
        └── location-verify/
            └── index.ts
```

---

## 3. BACKEND — SUPABASE ARCHITEKTUR

### 3.1 Datenbank-Schema (PostgreSQL + PostGIS)

```sql
-- ============================================================
-- EXTENSION
-- ============================================================
CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS pg_trgm;     -- Fuzzy Search
CREATE EXTENSION IF NOT EXISTS unaccent;    -- Umlaut-normalisierte Suche


-- ============================================================
-- ENUM TYPES
-- ============================================================
CREATE TYPE location_category AS ENUM (
  'bio_bauernhof', 'demeter_hof', 'hofladen', 'milchautomat',
  'fischerei', 'wildfleisch_anbieter', 'biomarkt_naturkost',
  'wochen_markt', 'direktvermarkter_sonstig', 'metzger', 'imker'
);

CREATE TYPE location_status AS ENUM ('aktiv', 'inaktiv', 'ungeprueft', 'gemeldet');
CREATE TYPE certification_type AS ENUM ('bio', 'demeter', 'naturland', 'bioland', 'biokreis', 'keine');
CREATE TYPE country_code AS ENUM ('DE', 'AT', 'CH');
CREATE TYPE news_type AS ENUM ('neu', 'sortiment', 'saison', 'regional', 'info', 'betreiber', 'warnung');
CREATE TYPE trust_level AS ENUM ('manuell_verifiziert', 'osm_enriched', 'osm_only', 'ugc_unmoderiert');


-- ============================================================
-- TABLE: locations
-- ============================================================
CREATE TABLE locations (
  id                    UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  slug                  TEXT UNIQUE NOT NULL,
  name                  TEXT NOT NULL,
  kategorie             location_category NOT NULL,
  unterkategorien       TEXT[],

  -- Adresse
  adresse_strasse       TEXT,
  adresse_ort           TEXT NOT NULL,
  adresse_plz           TEXT,
  land                  country_code NOT NULL DEFAULT 'DE',

  -- Geo (PostGIS)
  geo                   GEOGRAPHY(Point, 4326) NOT NULL,

  -- Kontakt
  telefon               TEXT,
  website               TEXT,
  email                 TEXT,

  -- Öffnungszeiten (OSM-Format: "Mo-Fr 08:00-18:00; Sa 08:00-13:00")
  oeffnungszeiten       JSONB,

  -- Produkt-Flags (Boolean)
  hat_rohmilch          BOOLEAN DEFAULT FALSE,
  hat_rohmilch_automat  BOOLEAN DEFAULT FALSE,
  hat_wildfleisch       BOOLEAN DEFAULT FALSE,
  hat_organe            BOOLEAN DEFAULT FALSE,
  hat_blut              BOOLEAN DEFAULT FALSE,
  hat_colostrum         BOOLEAN DEFAULT FALSE,
  hat_fisch             BOOLEAN DEFAULT FALSE,
  hat_kaese             BOOLEAN DEFAULT FALSE,
  hat_fleisch           BOOLEAN DEFAULT FALSE,
  hat_eier              BOOLEAN DEFAULT FALSE,
  hat_honig_roh         BOOLEAN DEFAULT FALSE,
  hat_fermentiertes     BOOLEAN DEFAULT FALSE,
  hat_knochen           BOOLEAN DEFAULT FALSE,

  -- Zertifizierungen
  zertifizierungen      certification_type[],

  -- Metadaten
  preisniveau           SMALLINT CHECK (preisniveau BETWEEN 1 AND 3),
  kurzbeschreibung      TEXT,
  besonderheiten        TEXT,
  saisonale_hinweise    JSONB,
  tags                  TEXT[],

  -- Trust & Verifikation
  trust_level           trust_level NOT NULL DEFAULT 'osm_only',
  quellenvertrauensscore NUMERIC(3,2) DEFAULT 0.6 CHECK (quellenvertrauensscore BETWEEN 0 AND 1),
  letzte_verifikation   TIMESTAMPTZ,
  osm_id                TEXT,
  google_place_id       TEXT,
  newsbezug             BOOLEAN DEFAULT FALSE,

  -- Volltext-Suchindex
  search_vector         TSVECTOR,

  -- Status & Audit
  status                location_status DEFAULT 'ungeprueft',
  erstellt_am           TIMESTAMPTZ DEFAULT NOW(),
  aktualisiert_am       TIMESTAMPTZ DEFAULT NOW(),
  erstellt_von          UUID REFERENCES auth.users(id)
);


-- ============================================================
-- TABLE: news_items
-- ============================================================
CREATE TABLE news_items (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  typ             news_type NOT NULL DEFAULT 'info',
  headline        TEXT NOT NULL,
  zusammenfassung TEXT,
  volltext        TEXT,
  quelle_url      TEXT,
  quelle_name     TEXT,
  location_id     UUID REFERENCES locations(id) ON DELETE SET NULL,
  region_tag      TEXT,
  geo             GEOGRAPHY(Point, 4326),
  veroeffentlicht_am TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  erstellt_am     TIMESTAMPTZ DEFAULT NOW(),
  is_published    BOOLEAN DEFAULT FALSE
);


-- ============================================================
-- TABLE: location_reports (Nutzer-Meldungen)
-- ============================================================
CREATE TABLE location_reports (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  location_id     UUID REFERENCES locations(id) ON DELETE CASCADE,
  report_typ      TEXT NOT NULL,  -- 'geschlossen', 'falsche_info', 'neu_vorschlagen', 'sonstiges'
  beschreibung    TEXT,
  vorgeschlagener_name TEXT,
  vorgeschlagene_adresse TEXT,
  vorgeschlagenes_geo GEOGRAPHY(Point, 4326),
  vorgeschlagene_kategorie location_category,
  vorgeschlagene_produkte TEXT[],
  kontakt_email   TEXT,
  erstellt_am     TIMESTAMPTZ DEFAULT NOW(),
  status          TEXT DEFAULT 'offen'  -- 'offen', 'bearbeitet', 'abgelehnt'
);


-- ============================================================
-- TABLE: opening_hours (normalisiert, optional)
-- ============================================================
-- Alternativ: JSONB direkt in locations.oeffnungszeiten
-- Format: { "Mo": "08:00-18:00", "Di": "08:00-18:00", ... "So": null }


-- ============================================================
-- INDEXES
-- ============================================================

-- Geo-Index für Nearby-Queries (GIST)
CREATE INDEX idx_locations_geo
  ON locations USING GIST (geo);

-- Kategorie-Filter
CREATE INDEX idx_locations_kategorie
  ON locations (kategorie);

-- Status-Filter (nur aktive zeigen)
CREATE INDEX idx_locations_status
  ON locations (status);

-- Produkt-Flags (am häufigsten genutzt)
CREATE INDEX idx_locations_rohmilch
  ON locations (hat_rohmilch) WHERE hat_rohmilch = TRUE;

CREATE INDEX idx_locations_wildfleisch
  ON locations (hat_wildfleisch) WHERE hat_wildfleisch = TRUE;

CREATE INDEX idx_locations_organe
  ON locations (hat_organe) WHERE hat_organe = TRUE;

-- Volltext-Suche
CREATE INDEX idx_locations_search_vector
  ON locations USING GIN (search_vector);

-- pg_trgm für Fuzzy-Suche auf Name
CREATE INDEX idx_locations_name_trgm
  ON locations USING GIN (name gin_trgm_ops);

-- News: nach Datum + Location
CREATE INDEX idx_news_veroeffentlicht
  ON news_items (veroeffentlicht_am DESC);

CREATE INDEX idx_news_location
  ON news_items (location_id);

CREATE INDEX idx_news_geo
  ON news_items USING GIST (geo);


-- ============================================================
-- TSVECTOR AUTO-UPDATE TRIGGER
-- ============================================================
CREATE OR REPLACE FUNCTION locations_search_vector_update()
RETURNS TRIGGER AS $$
BEGIN
  NEW.search_vector :=
    setweight(to_tsvector('german', coalesce(NEW.name, '')), 'A') ||
    setweight(to_tsvector('german', coalesce(NEW.adresse_ort, '')), 'B') ||
    setweight(to_tsvector('german', coalesce(NEW.kurzbeschreibung, '')), 'C') ||
    setweight(to_tsvector('german', coalesce(array_to_string(NEW.tags, ' '), '')), 'D');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tsvector_update
  BEFORE INSERT OR UPDATE ON locations
  FOR EACH ROW EXECUTE FUNCTION locations_search_vector_update();


-- ============================================================
-- AKTUALISIERT_AM TRIGGER
-- ============================================================
CREATE OR REPLACE FUNCTION set_aktualisiert_am()
RETURNS TRIGGER AS $$
BEGIN NEW.aktualisiert_am = NOW(); RETURN NEW; END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER locations_aktualisiert_am
  BEFORE UPDATE ON locations
  FOR EACH ROW EXECUTE FUNCTION set_aktualisiert_am();
```

---

### 3.2 Kern-Queries (PostGIS)

```sql
-- ============================================================
-- NEARBY LOCATIONS (Haupt-Query)
-- ============================================================
-- Parameter: lat, lng (User-Position), radius_km, Produkt-Filter, Kategorie-Filter

SELECT
  id, slug, name, kategorie, trust_level,
  hat_rohmilch, hat_wildfleisch, hat_organe, hat_eier,
  hat_honig_roh, hat_kaese, hat_fisch, hat_blut, hat_colostrum,
  zertifizierungen, oeffnungszeiten, preisniveau,
  adresse_ort, adresse_plz, land,
  quellenvertrauensscore, letzte_verifikation,
  -- Distanz in Metern
  ST_Distance(geo::geography, ST_MakePoint($lng, $lat)::geography) AS distanz_meter,
  -- Distanz-Sort Operator (nutzt GIST-Index)
  geo <-> ST_MakePoint($lng, $lat)::geography AS sort_key
FROM locations
WHERE
  status = 'aktiv'
  -- Radius-Filter (nutzt GIST-Index via ST_DWithin)
  AND ST_DWithin(
    geo::geography,
    ST_MakePoint($lng, $lat)::geography,
    $radius_km * 1000  -- Meter
  )
  -- Produkt-Filter (optional, AND-verknüpft)
  AND ($rohmilch    = FALSE OR hat_rohmilch    = TRUE)
  AND ($wildfleisch = FALSE OR hat_wildfleisch = TRUE)
  AND ($organe      = FALSE OR hat_organe      = TRUE)
  AND ($fisch       = FALSE OR hat_fisch       = TRUE)
  AND ($eier        = FALSE OR hat_eier        = TRUE)
  AND ($kaese       = FALSE OR hat_kaese       = TRUE)
  AND ($honig       = FALSE OR hat_honig_roh   = TRUE)
  AND ($blut        = FALSE OR hat_blut        = TRUE)
  AND ($colostrum   = FALSE OR hat_colostrum   = TRUE)
  -- Kategorie-Filter
  AND ($kategorien IS NULL OR kategorie = ANY($kategorien))
  -- Zertifizierungs-Filter
  AND ($zertifizierungen IS NULL OR zertifizierungen && $zertifizierungen)
ORDER BY sort_key ASC  -- Nearest first, nutzt GIST-Index
LIMIT 50;


-- ============================================================
-- VOLLTEXT-SUCHE + FUZZY
-- ============================================================
SELECT
  id, slug, name, kategorie, adresse_ort,
  geo <-> ST_MakePoint($lng, $lat)::geography AS distanz_sort,
  ts_rank(search_vector, query) AS relevanz
FROM locations,
  websearch_to_tsquery('german', $suchbegriff) query
WHERE
  status = 'aktiv'
  AND (
    -- Volltext-Treffer
    search_vector @@ query
    -- ODER Fuzzy-Treffer auf Name (Tippfehler-tolerant)
    OR name % $suchbegriff
  )
ORDER BY
  relevanz DESC,
  distanz_sort ASC
LIMIT 20;


-- ============================================================
-- NEWS GEO-RELEVANT (für User-Region)
-- ============================================================
SELECT
  n.id, n.typ, n.headline, n.zusammenfassung,
  n.region_tag, n.veroeffentlicht_am, n.location_id,
  l.name AS location_name, l.adresse_ort
FROM news_items n
LEFT JOIN locations l ON n.location_id = l.id
WHERE
  n.is_published = TRUE
  AND (
    -- Geo-relevante News (wenn geo vorhanden)
    n.geo IS NULL
    OR ST_DWithin(
      n.geo::geography,
      ST_MakePoint($lng, $lat)::geography,
      $radius_km * 1000
    )
  )
ORDER BY n.veroeffentlicht_am DESC
LIMIT 30;
```

---

### 3.3 Row Level Security (RLS)

```sql
-- Alle können aktive Locations lesen
ALTER TABLE locations ENABLE ROW LEVEL SECURITY;

CREATE POLICY "public_read_active_locations"
  ON locations FOR SELECT
  USING (status = 'aktiv');

-- Reports: jeder kann erstellen, niemand kann lesen (nur Admin)
ALTER TABLE location_reports ENABLE ROW LEVEL SECURITY;

CREATE POLICY "public_insert_reports"
  ON location_reports FOR INSERT
  WITH CHECK (true);

-- News: nur published lesen
ALTER TABLE news_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "public_read_published_news"
  ON news_items FOR SELECT
  USING (is_published = TRUE);

-- Admin-Zugriff: Supabase Service Role (kein RLS)
-- Alle Schreiboperationen laufen über Service Role (Edge Functions)
```

---

### 3.4 Edge Functions

#### news-ingestion (Supabase Edge Function, täglich via CRON)

```typescript
// supabase/functions/news-ingestion/index.ts
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const RSS_SOURCES = [
  { url: 'https://www.topagrar.com/rss', name: 'top agrar', region: 'DACH' },
  { url: 'https://www.bioland.de/rss',   name: 'Bioland',   region: 'DE' },
  { url: 'https://www.naturland.de/rss', name: 'Naturland', region: 'DE' },
  // weitere Quellen...
];

const PRIMAL_KEYWORDS = [
  'rohmilch', 'hofladen', 'direktvermarkter', 'wildfleisch',
  'demeter', 'bio-bauernhof', 'milchautomat', 'organe', 'innereien',
  'hofkäse', 'rohhonig', 'bone broth', 'knochenbrühe', 'colostrum'
];

Deno.serve(async () => {
  const supabase = createClient(
    Deno.env.get('SUPABASE_URL')!,
    Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!
  );

  for (const source of RSS_SOURCES) {
    const feed = await fetchAndParseRSS(source.url);
    for (const item of feed.items) {
      const isRelevant = PRIMAL_KEYWORDS.some(kw =>
        item.title.toLowerCase().includes(kw) ||
        item.description?.toLowerCase().includes(kw)
      );
      if (!isRelevant) continue;

      const newsType = classifyNewsType(item.title);
      const locationId = await matchLocation(supabase, item);

      await supabase.from('news_items').upsert({
        headline: item.title.substring(0, 200),
        zusammenfassung: item.description?.substring(0, 500),
        quelle_url: item.link,
        quelle_name: source.name,
        region_tag: source.region,
        typ: newsType,
        location_id: locationId,
        is_published: true,
        veroeffentlicht_am: item.pubDate,
      }, { onConflict: 'quelle_url' });
    }
  }

  return new Response('OK', { status: 200 });
});

function classifyNewsType(headline: string): string {
  if (/neu.*eröffn|eröffn.*neu/i.test(headline)) return 'neu';
  if (/saison|verfügbar|jetzt erhältlich/i.test(headline)) return 'saison';
  if (/sortiment|erweitert|jetzt auch/i.test(headline)) return 'sortiment';
  return 'info';
}
```

---

## 4. FLUTTER — CORE ARCHITEKTUR

### 4.1 Riverpod Providers

```dart
// lib/providers/location_providers.dart

// ── Geo State ────────────────────────────────────────────────
@riverpod
class UserPosition extends _$UserPosition {
  @override
  Future<Position?> build() async {
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) return null;
    return Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}

// ── Filter State ─────────────────────────────────────────────
@riverpod
class ActiveFilters extends _$ActiveFilters {
  @override
  LocationFilters build() => const LocationFilters();

  void setProduct(ProductFlag flag, bool value) {
    state = state.copyWith(products: {...state.products}..[flag] = value);
  }
  void setRadius(double km) => state = state.copyWith(radiusKm: km);
  void setOnlyOpen(bool v) => state = state.copyWith(onlyOpen: v);
  void setOnlyVerified(bool v) => state = state.copyWith(onlyVerified: v);
  void reset() => state = const LocationFilters();
}

// ── Nearby Locations ─────────────────────────────────────────
@riverpod
Future<List<Location>> nearbyLocations(NearbyLocationsRef ref) async {
  final position = await ref.watch(userPositionProvider.future);
  final filters = ref.watch(activeFiltersProvider);

  if (position == null) return [];

  return ref.watch(locationRepositoryProvider).getNearbyLocations(
    lat: position.latitude,
    lng: position.longitude,
    filters: filters,
  );
}

// ── Location Detail ──────────────────────────────────────────
@riverpod
Future<Location> locationDetail(LocationDetailRef ref, String id) async {
  return ref.watch(locationRepositoryProvider).getLocationById(id);
}

// ── Search ───────────────────────────────────────────────────
@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';
  void update(String q) => state = q;
}

@riverpod
Future<List<Location>> searchResults(SearchResultsRef ref) async {
  final query = ref.watch(searchQueryProvider);
  if (query.length < 2) return [];
  final position = await ref.watch(userPositionProvider.future);

  return ref.watch(locationRepositoryProvider).searchLocations(
    query: query,
    lat: position?.latitude,
    lng: position?.longitude,
  );
}
```

### 4.2 Location Repository

```dart
// lib/data/repositories/location_repository.dart

abstract class LocationRepository {
  Future<List<Location>> getNearbyLocations({
    required double lat,
    required double lng,
    required LocationFilters filters,
  });

  Future<Location> getLocationById(String id);

  Future<List<Location>> searchLocations({
    required String query,
    double? lat,
    double? lng,
  });

  Future<void> submitReport(LocationReport report);
}

// lib/data/datasources/remote/location_remote_datasource.dart

class LocationRemoteDataSource {
  final SupabaseClient _client;

  Future<List<Location>> getNearbyLocations({
    required double lat,
    required double lng,
    required LocationFilters filters,
  }) async {
    var query = _client
      .from('locations')
      .select('''
        id, slug, name, kategorie, trust_level,
        hat_rohmilch, hat_wildfleisch, hat_organe, hat_eier,
        hat_honig_roh, hat_kaese, hat_fisch, hat_blut, hat_colostrum,
        zertifizierungen, oeffnungszeiten, preisniveau,
        adresse_ort, adresse_plz, land, kurzbeschreibung,
        quellenvertrauensscore, letzte_verifikation
      ''')
      .eq('status', 'aktiv');

    // Produkt-Filter
    if (filters.products[ProductFlag.rohmilch] == true)
      query = query.eq('hat_rohmilch', true);
    if (filters.products[ProductFlag.wildfleisch] == true)
      query = query.eq('hat_wildfleisch', true);
    // ... weitere Flags

    // Geo-Query via RPC (PostGIS)
    final response = await _client.rpc('get_nearby_locations', params: {
      'lat': lat,
      'lng': lng,
      'radius_km': filters.radiusKm,
      'p_rohmilch': filters.products[ProductFlag.rohmilch] ?? false,
      'p_wildfleisch': filters.products[ProductFlag.wildfleisch] ?? false,
      // ... alle Flags
    });

    return (response as List).map((e) => Location.fromJson(e)).toList();
  }
}
```

### 4.3 GoRouter Konfiguration

```dart
// lib/core/router/app_router.dart

final appRouter = GoRouter(
  initialLocation: '/discover',
  routes: [
    // Onboarding (einmalig)
    GoRoute(
      path: '/onboarding',
      builder: (_, __) => const WelcomeScreen(),
      routes: [
        GoRoute(path: 'location',  builder: (_, __) => const LocationPermissionScreen()),
        GoRoute(path: 'products',  builder: (_, __) => const ProductPreferenceScreen()),
      ],
    ),

    // Main Shell (Bottom Nav)
    ShellRoute(
      builder: (_, __, child) => MainScaffold(child: child),
      routes: [
        GoRoute(path: '/discover', builder: (_, __) => const DiscoverScreen()),
        GoRoute(path: '/map',      builder: (_, __) => const MapScreen()),
        GoRoute(path: '/news',     builder: (_, __) => const NewsScreen()),
        GoRoute(path: '/favorites',builder: (_, __) => const FavoritesScreen()),
        GoRoute(path: '/profile',  builder: (_, __) => const ProfileScreen()),
      ],
    ),

    // Detail (Deep-Linkable)
    GoRoute(
      path: '/location/:id',
      builder: (_, state) => LocationDetailScreen(id: state.pathParameters['id']!),
    ),

    // Report
    GoRoute(
      path: '/report',
      builder: (_, state) => ReportLocationScreen(
        locationId: state.uri.queryParameters['locationId'],
      ),
    ),
  ],

  // Redirect: Onboarding beim ersten Start
  redirect: (context, state) {
    final hasCompletedOnboarding = SharedPreferencesService.hasCompletedOnboarding;
    if (!hasCompletedOnboarding && !state.fullPath!.startsWith('/onboarding')) {
      return '/onboarding';
    }
    return null;
  },
);
```

---

## 5. GEO-ARCHITEKTUR

### 5.1 PostGIS RPC Function (für Supabase)

```sql
-- Wird von Flutter über client.rpc('get_nearby_locations', ...) aufgerufen
CREATE OR REPLACE FUNCTION get_nearby_locations(
  lat FLOAT,
  lng FLOAT,
  radius_km FLOAT DEFAULT 10.0,
  p_rohmilch    BOOLEAN DEFAULT FALSE,
  p_wildfleisch BOOLEAN DEFAULT FALSE,
  p_organe      BOOLEAN DEFAULT FALSE,
  p_fisch       BOOLEAN DEFAULT FALSE,
  p_eier        BOOLEAN DEFAULT FALSE,
  p_kaese       BOOLEAN DEFAULT FALSE,
  p_honig       BOOLEAN DEFAULT FALSE,
  p_blut        BOOLEAN DEFAULT FALSE,
  p_colostrum   BOOLEAN DEFAULT FALSE,
  p_kategorien  location_category[] DEFAULT NULL,
  p_zertifizierungen certification_type[] DEFAULT NULL,
  p_limit       INT DEFAULT 50
)
RETURNS TABLE (
  id UUID, slug TEXT, name TEXT, kategorie location_category,
  trust_level trust_level, hat_rohmilch BOOLEAN, hat_wildfleisch BOOLEAN,
  hat_organe BOOLEAN, hat_eier BOOLEAN, hat_honig_roh BOOLEAN,
  hat_kaese BOOLEAN, hat_fisch BOOLEAN, hat_blut BOOLEAN, hat_colostrum BOOLEAN,
  zertifizierungen certification_type[], oeffnungszeiten JSONB,
  preisniveau SMALLINT, adresse_ort TEXT, adresse_plz TEXT, land country_code,
  kurzbeschreibung TEXT, quellenvertrauensscore NUMERIC,
  letzte_verifikation TIMESTAMPTZ,
  distanz_meter FLOAT
)
LANGUAGE sql STABLE AS $$
  SELECT
    l.id, l.slug, l.name, l.kategorie, l.trust_level,
    l.hat_rohmilch, l.hat_wildfleisch, l.hat_organe, l.hat_eier,
    l.hat_honig_roh, l.hat_kaese, l.hat_fisch, l.hat_blut, l.hat_colostrum,
    l.zertifizierungen, l.oeffnungszeiten, l.preisniveau,
    l.adresse_ort, l.adresse_plz, l.land, l.kurzbeschreibung,
    l.quellenvertrauensscore, l.letzte_verifikation,
    ST_Distance(l.geo, ST_MakePoint(lng, lat)::geography) AS distanz_meter
  FROM locations l
  WHERE
    l.status = 'aktiv'
    AND ST_DWithin(l.geo, ST_MakePoint(lng, lat)::geography, radius_km * 1000)
    AND (NOT p_rohmilch    OR l.hat_rohmilch    = TRUE)
    AND (NOT p_wildfleisch OR l.hat_wildfleisch = TRUE)
    AND (NOT p_organe      OR l.hat_organe      = TRUE)
    AND (NOT p_fisch       OR l.hat_fisch       = TRUE)
    AND (NOT p_eier        OR l.hat_eier        = TRUE)
    AND (NOT p_kaese       OR l.hat_kaese       = TRUE)
    AND (NOT p_honig       OR l.hat_honig_roh   = TRUE)
    AND (NOT p_blut        OR l.hat_blut        = TRUE)
    AND (NOT p_colostrum   OR l.hat_colostrum   = TRUE)
    AND (p_kategorien IS NULL OR l.kategorie = ANY(p_kategorien))
    AND (p_zertifizierungen IS NULL OR l.zertifizierungen && p_zertifizierungen)
  ORDER BY l.geo <-> ST_MakePoint(lng, lat)::geography
  LIMIT p_limit;
$$;
```

---

## 6. CACHING & OFFLINE-STRATEGIE

### 6.1 Caching-Layer

```
┌─────────────────────────────────────────────────────────┐
│                     Flutter App                          │
│                                                          │
│  ┌──────────────┐   ┌──────────────┐   ┌─────────────┐ │
│  │   Memory     │   │     Hive     │   │  Supabase   │ │
│  │   Cache      │ → │  (Disk)      │ → │  (Remote)   │ │
│  │  (Riverpod)  │   │              │   │             │ │
│  └──────────────┘   └──────────────┘   └─────────────┘ │
│                                                          │
│  TTL Memory: 5 min   TTL Disk: 24h    TTL Remote: live  │
└─────────────────────────────────────────────────────────┘
```

**Was gecacht wird:**

| Daten | Memory | Disk (Hive) | TTL |
|-------|--------|-------------|-----|
| Nearby Locations (letzter Stand) | ✓ | ✓ | 5 min / 24h |
| Location Detail | ✓ | ✓ (wenn Favorit) | 10 min / 7 Tage |
| News Feed | ✓ | ✗ | 15 min |
| Favoriten | ✓ | ✓ (permanent) | — |
| Safety-Modal Bestätigung | — | ✓ (SharedPrefs) | permanent |
| User-Position | ✓ | ✗ | 30 sec |

### 6.2 Offline-Verhalten

```
Online:    Supabase → Memory Cache → UI
Offline:   Memory Cache → Hive Disk Cache → UI
           + "Offline-Modus"-Banner (unobtrusive, top of screen)

Favoriten:   Immer offline verfügbar (Hive)
Karte Tiles: flutter_map kann Tile-Cache nutzen (lokal)
News:        Nur mit Verbindung (kein Offline-Cache)
Suche:       Kein Offline-Support (Hinweis anzeigen)
```

---

## 7. AUTH-STRATEGIE

### MVP (V1)

- **Kein Nutzer-Login erforderlich**
- Alle Reads: anonym, via RLS `public_read`
- Reports/Meldungen: anonym möglich (nur E-Mail optional)
- Favoriten: lokal gespeichert (Hive), kein Sync

### V2 (Betreiber-Login)

```
Supabase Auth:
  - Email + Magic Link (kein Passwort)
  - Betreiber-Rolle via custom claim: { "role": "betreiber" }
  - RLS: Betreiber kann eigene Location updaten
  - Dashboard: React (separate Web-App) oder Flutter Web

Nutzer-Account (optional, V2):
  - Email-Login
  - Favoriten-Sync über Supabase (locations_favorites Tabelle)
  - Push-Token Speicherung
```

---

## 8. NEWS-INGESTION PIPELINE

```
┌──────────────────────────────────────────────────────┐
│                 NEWS INGESTION PIPELINE               │
│                                                       │
│  RSS Sources ──► Edge Function (täglich 06:00 UTC)   │
│                        │                             │
│                   Parse + Filter                      │
│                  (PRIMAL_KEYWORDS)                    │
│                        │                             │
│                  Typ-Klassifizierung                  │
│                  (neu/saison/sortiment/info)           │
│                        │                             │
│                  Location Matching                    │
│               (Fuzzy-Match auf Name/PLZ)              │
│                        │                             │
│                  Geo-Tagging                          │
│              (aus Location oder PLZ)                  │
│                        │                             │
│              INSERT → news_items                      │
│              (upsert on quelle_url conflict)          │
│                        │                             │
│  Flutter App ◄── Supabase Realtime (optional V2)     │
└──────────────────────────────────────────────────────┘

CRON Schedule (Supabase):
  select cron.schedule('news-ingestion', '0 6 * * *',
    'SELECT net.http_post(''<edge-function-url>'', ...) AS request_id'
  );
```

---

## 9. ANALYTICS & MONITORING

### 9.1 Sentry (Flutter Crash Reporting)

```dart
// main.dart
await SentryFlutter.init(
  (options) {
    options.dsn = Env.sentryDsn;
    options.tracesSampleRate = 0.1; // 10% Performance Traces
    options.environment = kReleaseMode ? 'production' : 'development';
  },
  appRunner: () => runApp(ProviderScope(child: PrimalApp())),
);
```

### 9.2 Supabase Dashboard Monitoring

- Query-Performance: Slow-Query-Log für Geo-Queries
- Index-Nutzung: `EXPLAIN ANALYZE` für `get_nearby_locations`
- Row Count Trends: Locations, News, Reports
- Realtime Connection Count

### 9.3 Minimale Analytics (Privacy-First)

Kein Firebase Analytics, kein tracking-heavy Tool.

```
Gemessen (anonym, aggregiert):
  - Screen-Views (welcher Tab am häufigsten)
  - Filter-Kombinationen (welche Produkte am häufigsten gesucht)
  - Geo-Region (Bundesland-Level, kein genaues GPS)
  - App-Version + OS-Version für Crash-Correlation

NICHT gemessen:
  - User-Identität
  - Suchbegriffe
  - Besuchte Locations (personenbezogen)
```

---

## 10. CI/CD PIPELINE

```yaml
# .github/workflows/build.yml

name: Build & Deploy

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with: { flutter-version: '3.x' }
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test

  build-ios:
    needs: test
    runs-on: macos-latest
    if: github.ref == 'refs/heads/main'
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
      - run: flutter build ipa --release
      - name: Upload to TestFlight
        run: bundle exec fastlane ios beta

  build-android:
    needs: test
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
      - run: flutter build appbundle --release
      - name: Upload to Play Internal Track
        run: bundle exec fastlane android internal
```

---

## 11. PUBSPEC.YAML (ABHÄNGIGKEITEN)

```yaml
name: primal_location
description: Premium Food Discovery App für natürliche Lebensmittel (DACH)
version: 1.0.0+1

environment:
  sdk: '>=3.2.0 <4.0.0'
  flutter: '>=3.16.0'

dependencies:
  flutter:
    sdk: flutter

  # Backend
  supabase_flutter: ^2.5.0

  # State Management
  flutter_riverpod: ^2.5.0
  riverpod_annotation: ^2.3.0

  # Navigation
  go_router: ^13.0.0

  # Karte
  flutter_map: ^7.0.0
  flutter_map_marker_cluster: ^1.3.0
  latlong2: ^0.9.0

  # Lokaler Storage
  hive_flutter: ^1.1.0
  shared_preferences: ^2.2.0

  # Standort
  geolocator: ^12.0.0

  # Netzwerk / HTTP
  dio: ^5.4.0

  # Fehlerbehandlung
  fpdart: ^1.1.0        # Functional: Either, Option
  sentry_flutter: ^8.0.0

  # Utilities
  intl: ^0.19.0          # Datum/Zeit Formatierung
  url_launcher: ^6.2.0   # Website/Maps öffnen
  share_plus: ^9.0.0     # Teilen
  cached_network_image: ^3.3.0
  shimmer: ^3.0.0        # Skeleton Screens

  # Icons
  lucide_icons_flutter: ^0.0.2  # oder custom SVG

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.0
  riverpod_generator: ^2.4.0
  hive_generator: ^2.0.0
  mockito: ^5.4.0
  flutter_lints: ^4.0.0
```

---

## 12. OFFENE RISIKEN & TECHNISCHE ENTSCHEIDUNGEN

| Thema | Entscheidung | Risiko | Mitigation |
|-------|-------------|--------|-----------|
| Karten-Tiles | OpenStreetMap Standard oder Mapbox Custom | OSM: kostenlos aber Standard-Look; Mapbox: Custom Style, 50K requests/Monat kostenlos | Mapbox für MVP, OSM als Fallback |
| Geo-Query Performance | PostGIS `ST_DWithin` + GIST-Index | Bei 10K+ Locations + hohem Traffic → langsam | Index prüfen, `EXPLAIN ANALYZE` vor Launch |
| Flutter Web | Nicht geplant für V1 | — | Admin-Dashboard erst V2 |
| Realtime Updates | Kein Realtime für V1 (Pull-to-Refresh) | Nutzer sieht keine Live-Updates | Akzeptiert für MVP |
| News-Qualität | Automatischer RSS-Ingestion + Keywords | False Positives (irrelevante News) | Manuelle Moderation-Queue im Admin |
| Supabase Plan | Free → Pro bei >500MB DB oder >5GB Transfer | — | Pro Plan ab Launch (~$25/Monat) |
| Map Marker Performance | flutter_map + Custom SVG Marker | Bei 200+ Marker in View → Jank | Clustering ab 50+ Marker im Viewport |

---

*Primal Location Phase 5 — Abgeschlossen April 2026*
