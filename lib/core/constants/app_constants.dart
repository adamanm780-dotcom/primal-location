class AppConstants {
  AppConstants._();

  // Supabase — replace with real credentials from supabase.com project settings
  static const supabaseUrl = 'https://YOUR_PROJECT.supabase.co';
  static const supabaseAnonKey = 'YOUR_ANON_KEY';

  // Hive box names
  static const favoritesBox = 'primal_favorites';
  static const cacheBox = 'primal_cache';
  static const prefsBox = 'primal_prefs';

  // Shared Preferences keys
  static const onboardingDoneKey = 'onboarding_done';
  static const safetyModalShownKey = 'safety_modal_shown';
  static const locationPermissionAskedKey = 'location_permission_asked';

  // Cache TTLs
  static const nearbyLocationsCacheTtl = Duration(minutes: 5);
  static const locationDetailCacheTtl = Duration(hours: 24);
  static const newsCacheTtl = Duration(minutes: 30);

  // Search
  static const defaultSearchRadiusKm = 25.0;
  static const maxSearchRadiusKm = 100.0;
  static const minSearchRadiusKm = 5.0;
  static const maxSearchResults = 50;

  // Map
  static const defaultMapZoom = 11.0;
  static const detailMapZoom = 15.0;
  static const osmTileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  // Legal
  static const rohmilchWarningRequired = true;
  static const wildfleischWarningRequired = true;
}
