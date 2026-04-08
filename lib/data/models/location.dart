import 'package:latlong2/latlong.dart';

import 'product_category.dart';

class Location {
  const Location({
    required this.id,
    required this.name,
    required this.slug,
    required this.category,
    required this.coordinates,
    required this.address,
    required this.country,
    this.description,
    this.shortDescription,
    this.website,
    this.phone,
    this.email,
    this.products = const [],
    this.openingHours = const {},
    this.imageUrls = const [],
    this.tags = const [],
    this.trustLevel = TrustLevel.osm_only,
    this.isBio = false,
    this.isDemeter = false,
    this.hatRohmilch = false,
    this.hatWildfleisch = false,
    this.hatInnereien = false,
    this.hatColostrum = false,
    this.hatBlut = false,
    this.hatFisch = false,
    this.confidenceLevel = 'medium',
    this.dataOrigin,
    this.evidenceText,
    this.inferenceType,
    this.isHiddenGem = false,
    this.distanceMeters,
    this.isOpen,
    this.lastVerified,
    this.createdAt,
  });

  final String id;
  final String name;
  final String slug;
  final LocationCategory category;
  final LatLng coordinates;
  final String address;
  final String country; // 'DE' | 'AT' | 'CH'

  final String? description;
  final String? shortDescription;
  final String? website;
  final String? phone;
  final String? email;

  final List<ProductTag> products;

  /// Key: weekday number (1=Mon, 7=Sun), Value: "09:00–18:00" or "geschlossen"
  final Map<int, String> openingHours;

  final List<String> imageUrls;
  final List<String> tags;
  final TrustLevel trustLevel;

  // Product availability flags (denormalised for fast filtering)
  final bool isBio;
  final bool isDemeter;
  final bool hatRohmilch;
  final bool hatWildfleisch;
  final bool hatInnereien;
  final bool hatColostrum;
  final bool hatBlut;
  final bool hatFisch;

  // Data provenance
  final String confidenceLevel; // 'high' | 'medium' | 'low'
  final String? dataOrigin;
  final String? evidenceText;
  final String? inferenceType;
  final bool isHiddenGem;

  // Runtime-computed fields (set by repository after geo query)
  final double? distanceMeters;
  final bool? isOpen;
  final DateTime? lastVerified;
  final DateTime? createdAt;

  // ── Computed getters ────────────────────────────────────────────────────────

  String get distanzFormatiert {
    if (distanceMeters == null) return '';
    if (distanceMeters! < 1000) {
      return '${distanceMeters!.round()} m';
    }
    final km = distanceMeters! / 1000;
    return '${km.toStringAsFixed(1)} km';
  }

  bool get hatSafetyProdukt =>
      hatRohmilch || hatWildfleisch || hatColostrum || hatBlut;

  bool get isVerified =>
      trustLevel == TrustLevel.manuell_verifiziert ||
      trustLevel == TrustLevel.osm_enriched;

  String get thumbnailUrl =>
      imageUrls.isNotEmpty ? imageUrls.first : '';

  Location copyWith({
    double? distanceMeters,
    bool? isOpen,
  }) {
    return Location(
      id: id,
      name: name,
      slug: slug,
      category: category,
      coordinates: coordinates,
      address: address,
      country: country,
      description: description,
      shortDescription: shortDescription,
      website: website,
      phone: phone,
      email: email,
      products: products,
      openingHours: openingHours,
      imageUrls: imageUrls,
      tags: tags,
      trustLevel: trustLevel,
      isBio: isBio,
      isDemeter: isDemeter,
      hatRohmilch: hatRohmilch,
      hatWildfleisch: hatWildfleisch,
      hatInnereien: hatInnereien,
      hatColostrum: hatColostrum,
      hatBlut: hatBlut,
      hatFisch: hatFisch,
      confidenceLevel: confidenceLevel,
      dataOrigin: dataOrigin,
      evidenceText: evidenceText,
      inferenceType: inferenceType,
      isHiddenGem: isHiddenGem,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      isOpen: isOpen ?? this.isOpen,
      lastVerified: lastVerified,
      createdAt: createdAt,
    );
  }

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String? ?? '',
      category: LocationCategoryX.fromString(json['category'] as String),
      coordinates: LatLng(
        (json['lat'] as num).toDouble(),
        (json['lng'] as num).toDouble(),
      ),
      address: json['address'] as String? ?? '',
      country: json['country'] as String? ?? 'DE',
      description: json['description'] as String?,
      shortDescription: json['short_description'] as String?,
      website: json['website'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      products: (json['products'] as List<dynamic>? ?? [])
          .map((p) => ProductTagX.fromString(p as String))
          .whereType<ProductTag>()
          .toList(),
      imageUrls: (json['image_urls'] as List<dynamic>? ?? [])
          .map((e) => e as String)
          .toList(),
      tags: (json['tags'] as List<dynamic>? ?? [])
          .map((e) => e as String)
          .toList(),
      trustLevel: TrustLevelX.fromString(
          json['trust_level'] as String? ?? 'ugc_unmoderiert'),
      isBio: json['is_bio'] as bool? ?? false,
      isDemeter: json['is_demeter'] as bool? ?? false,
      hatRohmilch: json['hat_rohmilch'] as bool? ?? false,
      hatWildfleisch: json['hat_wildfleisch'] as bool? ?? false,
      hatInnereien: json['hat_innereien'] as bool? ?? false,
      hatColostrum: json['hat_colostrum'] as bool? ?? false,
      hatBlut: json['hat_blut'] as bool? ?? false,
      hatFisch: json['hat_fisch'] as bool? ?? false,
      confidenceLevel: json['confidence_level'] as String? ?? 'medium',
      dataOrigin: json['data_origin'] as String?,
      evidenceText: json['evidence_text'] as String?,
      inferenceType: json['inference_type'] as String?,
      isHiddenGem: json['is_hidden_gem'] as bool? ?? false,
      distanceMeters: json['distance_meters'] != null
          ? (json['distance_meters'] as num).toDouble()
          : null,
      lastVerified: json['last_verified'] != null
          ? DateTime.parse(json['last_verified'] as String)
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'slug': slug,
        'category': category.name,
        'lat': coordinates.latitude,
        'lng': coordinates.longitude,
        'address': address,
        'country': country,
        'description': description,
        'short_description': shortDescription,
        'website': website,
        'phone': phone,
        'email': email,
        'products': products.map((p) => p.name).toList(),
        'image_urls': imageUrls,
        'tags': tags,
        'trust_level': trustLevel.name,
        'is_bio': isBio,
        'is_demeter': isDemeter,
        'hat_rohmilch': hatRohmilch,
        'hat_wildfleisch': hatWildfleisch,
        'hat_innereien': hatInnereien,
        'hat_colostrum': hatColostrum,
        'hat_blut': hatBlut,
        'hat_fisch': hatFisch,
        'confidence_level': confidenceLevel,
        'data_origin': dataOrigin,
        'evidence_text': evidenceText,
        'inference_type': inferenceType,
        'is_hidden_gem': isHiddenGem,
      };
}
