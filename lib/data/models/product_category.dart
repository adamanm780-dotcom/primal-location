import 'package:flutter/material.dart';

import '../../core/theme/tokens.dart';

/// All product categories the app recognises.
/// Maps directly to the `location_category` PostgreSQL ENUM in Supabase.
enum LocationCategory {
  bio_bauernhof,
  demeter_hof,
  hofladen,
  milchautomat,
  wildfleisch,
  fischhof,
  bioladen,
  naturkostladen,
  wochen_markt,
  direkt_vermarkter,
  kaeserei,
  imkerei,
  jagdhof,
}

extension LocationCategoryX on LocationCategory {
  String get label {
    switch (this) {
      case LocationCategory.bio_bauernhof:
        return 'Bio-Bauernhof';
      case LocationCategory.demeter_hof:
        return 'Demeter-Hof';
      case LocationCategory.hofladen:
        return 'Hofladen';
      case LocationCategory.milchautomat:
        return 'Milchautomat';
      case LocationCategory.wildfleisch:
        return 'Wildfleisch';
      case LocationCategory.fischhof:
        return 'Fischhof';
      case LocationCategory.bioladen:
        return 'Bioladen';
      case LocationCategory.naturkostladen:
        return 'Naturkostladen';
      case LocationCategory.wochen_markt:
        return 'Wochenmarkt';
      case LocationCategory.direkt_vermarkter:
        return 'Direktvermarkter';
      case LocationCategory.kaeserei:
        return 'Käserei';
      case LocationCategory.imkerei:
        return 'Imkerei';
      case LocationCategory.jagdhof:
        return 'Jagdhof';
    }
  }

  String get emoji {
    switch (this) {
      case LocationCategory.bio_bauernhof:
        return '🌾';
      case LocationCategory.demeter_hof:
        return '🌱';
      case LocationCategory.hofladen:
        return '🏪';
      case LocationCategory.milchautomat:
        return '🥛';
      case LocationCategory.wildfleisch:
        return '🦌';
      case LocationCategory.fischhof:
        return '🐟';
      case LocationCategory.bioladen:
        return '🛒';
      case LocationCategory.naturkostladen:
        return '🌿';
      case LocationCategory.wochen_markt:
        return '🏕';
      case LocationCategory.direkt_vermarkter:
        return '🚜';
      case LocationCategory.kaeserei:
        return '🧀';
      case LocationCategory.imkerei:
        return '🍯';
      case LocationCategory.jagdhof:
        return '🏹';
    }
  }

  Color get markerColor {
    switch (this) {
      case LocationCategory.milchautomat:
        return PrimalColors.markerMilchautomat;
      case LocationCategory.wildfleisch:
      case LocationCategory.jagdhof:
        return PrimalColors.markerWildfleisch;
      case LocationCategory.demeter_hof:
        return PrimalColors.markerDemeter;
      default:
        return PrimalColors.markerDefault;
    }
  }

  static LocationCategory fromString(String value) {
    return LocationCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => LocationCategory.hofladen,
    );
  }
}

/// Products/Sortiment that a location can offer.
/// Used for filtering and display in detail screen.
enum ProductTag {
  rohmilch,
  kaese,
  fleisch,
  wildfleisch,
  fisch,
  colostrum,
  innereien,
  blut,
  knochen,
  bone_broth,
  eier,
  honig,
  fermentiertes,
  gemuese,
  obst,
  brot,
  demeter,
}

extension ProductTagX on ProductTag {
  String get label {
    switch (this) {
      case ProductTag.rohmilch:
        return 'Rohmilch';
      case ProductTag.kaese:
        return 'Käse';
      case ProductTag.fleisch:
        return 'Fleisch';
      case ProductTag.wildfleisch:
        return 'Wildfleisch';
      case ProductTag.fisch:
        return 'Fisch';
      case ProductTag.colostrum:
        return 'Colostrum';
      case ProductTag.innereien:
        return 'Innereien';
      case ProductTag.blut:
        return 'Tierblut';
      case ProductTag.knochen:
        return 'Knochen';
      case ProductTag.bone_broth:
        return 'Bone Broth';
      case ProductTag.eier:
        return 'Eier';
      case ProductTag.honig:
        return 'Rohhonig';
      case ProductTag.fermentiertes:
        return 'Fermentiertes';
      case ProductTag.gemuese:
        return 'Gemüse';
      case ProductTag.obst:
        return 'Obst';
      case ProductTag.brot:
        return 'Brot';
      case ProductTag.demeter:
        return 'Demeter';
    }
  }

  /// Whether this product requires a mandatory health safety warning.
  bool get requiresSafetyWarning {
    switch (this) {
      case ProductTag.rohmilch:
      case ProductTag.colostrum:
      case ProductTag.blut:
      case ProductTag.wildfleisch:
        return true;
      default:
        return false;
    }
  }

  static ProductTag? fromString(String value) {
    try {
      return ProductTag.values.firstWhere((e) => e.name == value);
    } catch (_) {
      return null;
    }
  }
}

/// Trust level of a location's data — mapped from DB trust_level ENUM.
enum TrustLevel {
  manuell_verifiziert,
  osm_enriched,
  osm_only,
  ugc_moderiert,
  ugc_unmoderiert,
}

extension TrustLevelX on TrustLevel {
  String get label {
    switch (this) {
      case TrustLevel.manuell_verifiziert:
        return 'Manuell verifiziert';
      case TrustLevel.osm_enriched:
        return 'OSM + verifiziert';
      case TrustLevel.osm_only:
        return 'OpenStreetMap';
      case TrustLevel.ugc_moderiert:
        return 'Community (moderiert)';
      case TrustLevel.ugc_unmoderiert:
        return 'Community';
    }
  }

  double get score {
    switch (this) {
      case TrustLevel.manuell_verifiziert:
        return 1.0;
      case TrustLevel.osm_enriched:
        return 0.8;
      case TrustLevel.osm_only:
        return 0.6;
      case TrustLevel.ugc_moderiert:
        return 0.5;
      case TrustLevel.ugc_unmoderiert:
        return 0.3;
    }
  }

  Color get color {
    if (score >= 0.8) return PrimalColors.success;
    if (score >= 0.5) return PrimalColors.warning;
    return PrimalColors.textTertiary;
  }

  static TrustLevel fromString(String value) {
    return TrustLevel.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TrustLevel.ugc_unmoderiert,
    );
  }
}
