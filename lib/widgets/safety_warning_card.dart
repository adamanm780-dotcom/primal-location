import 'package:flutter/material.dart';

import '../core/theme/text_styles.dart';
import '../core/theme/tokens.dart';
import '../data/models/product_category.dart';

/// Legally-required safety warning displayed whenever a location carries
/// raw milk (Rohmilch), game meat (Wildfleisch), blood products, or colostrum.
///
/// §17 Tier-LMHV mandates the raw milk warning text verbatim.
class SafetyWarningCard extends StatelessWidget {
  const SafetyWarningCard({
    super.key,
    required this.product,
    this.compact = false,
  });

  final ProductTag product;

  /// Compact mode for inline display (e.g., location cards).
  /// Full mode for detail screens and modal dialogs.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final text = _warningText(product);
    if (text == null) return const SizedBox.shrink();

    if (compact) {
      return _CompactWarning(product: product, text: text);
    }
    return _FullWarning(product: product, text: text);
  }

  static String? _warningText(ProductTag product) {
    switch (product) {
      case ProductTag.rohmilch:
        return 'Rohmilch — Vorzugsmilch. Vor dem Verzehr abkochen.\n'
            'Nicht für Schwangere, Kinder unter 3 Jahren, ältere und '
            'immungeschwächte Personen geeignet.';
      case ProductTag.wildfleisch:
        return 'Wildfleisch aus regionaler Jagd. Bitte auf ordnungsgemäße '
            'Verarbeitung achten. Bei Wildschweinen: Trichinentest vorgeschrieben.';
      case ProductTag.colostrum:
        return 'Colostrum (Biestmilch) — in Deutschland derzeit kein zugelassenes '
            'Lebensmittel. Vor dem Kauf Rechtslage prüfen.';
      case ProductTag.blut:
        return 'Tierblut — nur verzehren, wenn ordnungsgemäß verarbeitet und '
            'erhitzt. Rohes Blut enthält Krankheitserreger.';
      default:
        return null;
    }
  }
}

class _FullWarning extends StatelessWidget {
  const _FullWarning({required this.product, required this.text});
  final ProductTag product;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PrimalColors.safetyBg,
        borderRadius: BorderRadius.circular(PrimalRadius.md),
        border: Border.all(color: PrimalColors.safetyBorder, width: 1.5),
      ),
      padding: const EdgeInsets.all(PrimalSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            color: PrimalColors.safetyIcon,
            size: 22,
          ),
          const SizedBox(width: PrimalSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sicherheitshinweis',
                  style: PrimalTextStyles.labelMd.copyWith(
                    color: PrimalColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: PrimalSpacing.xxs),
                Text(
                  text,
                  style: PrimalTextStyles.bodySm.copyWith(
                    color: PrimalColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactWarning extends StatelessWidget {
  const _CompactWarning({required this.product, required this.text});
  final ProductTag product;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PrimalColors.safetyBg,
        borderRadius: BorderRadius.circular(PrimalRadius.sm),
        border: Border.all(color: PrimalColors.safetyBorder),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: PrimalSpacing.sm,
        vertical: PrimalSpacing.xxs + 2,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            color: PrimalColors.safetyIcon,
            size: 14,
          ),
          const SizedBox(width: 4),
          Text(
            product.label,
            style: PrimalTextStyles.labelSm.copyWith(
              color: PrimalColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Full-screen safety acknowledgement modal.
/// Shown once per app session when the user first searches for Rohmilch.
class SafetyAcknowledgeModal extends StatelessWidget {
  const SafetyAcknowledgeModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: PrimalColors.bgSurface,
        borderRadius: PrimalRadius.bottomSheetRadius,
      ),
      padding: const EdgeInsets.all(PrimalSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: PrimalColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: PrimalSpacing.xl),
          const Icon(
            Icons.health_and_safety_outlined,
            color: PrimalColors.safetyIcon,
            size: 48,
          ),
          const SizedBox(height: PrimalSpacing.md),
          Text(
            'Sicherheitshinweis',
            style: PrimalTextStyles.h1,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: PrimalSpacing.md),
          Text(
            'Einige Produkte in dieser App — insbesondere Rohmilch, Wildfleisch '
            'und rohe tierische Produkte — erfordern besondere Sorgfalt beim Umgang '
            'und Verzehr.\n\n'
            'Rohmilch muss vor dem Verzehr abgekocht werden. '
            'Nicht geeignet für Schwangere, Kleinkinder, ältere und '
            'immungeschwächte Personen.\n\n'
            'Primal Location weist an relevanten Stellen auf Risiken hin.',
            style: PrimalTextStyles.bodyMd.copyWith(
              color: PrimalColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: PrimalSpacing.xxl),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Verstanden, weiter'),
            ),
          ),
          const SizedBox(height: PrimalSpacing.sm),
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Mehr erfahren'),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }
}
