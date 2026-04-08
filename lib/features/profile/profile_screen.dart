import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/text_styles.dart';
import '../../core/theme/tokens.dart';
import '../../providers/favorites_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favCount = ref.watch(favoritesProvider).length;

    return Scaffold(
      backgroundColor: PrimalColors.bgBase,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            backgroundColor: PrimalColors.primary,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: PrimalColors.primary,
                child: const Center(
                  child: Text('🌿', style: TextStyle(fontSize: 64)),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                // ── Stats ──────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.all(PrimalSpacing.xl),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _Stat(label: 'Favoriten', value: '$favCount'),
                      _Stat(label: 'DACH-Orte', value: '500+'),
                      _Stat(label: 'Version', value: '1.0'),
                    ],
                  ),
                ),
                const Divider(color: PrimalColors.divider),

                // ── Menu items ─────────────────────────────────────────
                _MenuItem(
                  icon: Icons.info_outline,
                  label: 'Über Primal Location',
                  onTap: () => _showAbout(context),
                ),
                _MenuItem(
                  icon: Icons.shield_outlined,
                  label: 'Datenschutz & Rechtliches',
                  onTap: () => launchUrl(
                      Uri.parse('https://primal-location.app/datenschutz')),
                ),
                _MenuItem(
                  icon: Icons.health_and_safety_outlined,
                  label: 'Gesundheitshinweise',
                  onTap: () => _showHealthInfo(context),
                ),
                _MenuItem(
                  icon: Icons.storage_outlined,
                  label: 'Datenquellen',
                  onTap: () => _showDataSources(context),
                ),
                _MenuItem(
                  icon: Icons.flag_outlined,
                  label: 'Ort melden / Fehler melden',
                  onTap: () => launchUrl(
                      Uri.parse('mailto:hallo@primal-location.app')),
                ),
                _MenuItem(
                  icon: Icons.star_outline,
                  label: 'App bewerten',
                  onTap: () {}, // App Store link
                ),
                _MenuItem(
                  icon: Icons.share_outlined,
                  label: 'App teilen',
                  onTap: () {},
                ),

                const Divider(color: PrimalColors.divider),

                // ── Legal footer ───────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.all(PrimalSpacing.xl),
                  child: Text(
                    '© 2025 Primal Location\n'
                    'Alle Angaben ohne Gewähr. Für die Richtigkeit der '
                    'Daten kann keine Haftung übernommen werden.\n\n'
                    'Pflichthinweis: Rohmilch vor dem Verzehr abkochen.',
                    style: PrimalTextStyles.caption,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: PrimalSpacing.xxxl),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Primal Location'),
        content: const Text(
          'Primal Location hilft dir, natürliche, unverarbeitete Lebensmittelquellen '
          'im DACH-Raum zu entdecken. Hofläden, Milchautomaten, Direktvermarkter, '
          'Wildfleisch-Anbieter und mehr — klar kuratiert, seriös und transparent.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Schließen'),
          ),
        ],
      ),
    );
  }

  void _showHealthInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Gesundheitshinweise'),
        content: const SingleChildScrollView(
          child: Text(
            '🥛 ROHMILCH\n'
            'Rohmilch ist Vorzugsmilch und muss vor dem Verzehr abgekocht werden. '
            'Nicht geeignet für Schwangere, Kinder unter 3 Jahren, ältere und '
            'immungeschwächte Personen (§17 Tier-LMHV).\n\n'
            '🦌 WILDFLEISCH\n'
            'Wildfleisch aus regionaler Jagd sollte ordnungsgemäß verarbeitet sein. '
            'Bei Wildschweinen: Trichinentest ist Pflicht.\n\n'
            '🩸 TIERBLUT\n'
            'Rohes Tierblut nur verzehren, wenn ordnungsgemäß verarbeitet und erhitzt.\n\n'
            '🍼 COLOSTRUM\n'
            'In Deutschland derzeit kein zugelassenes Lebensmittel. '
            'Rechtslage vor dem Kauf prüfen.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Schließen'),
          ),
        ],
      ),
    );
  }

  void _showDataSources(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Datenquellen'),
        content: const Text(
          '• OpenStreetMap (OSM) — offene Geodaten\n'
          '• Manuelle Verifikation durch das Primal-Team\n'
          '• Demeter-Verband Direktvermarkter-Verzeichnis\n'
          '• Bioland- und Naturland-Register\n'
          '• Community-Meldungen (moderiert)\n\n'
          'Jeder Eintrag zeigt seinen Vertrauenslevel. '
          'Manuell verifizierte Orte wurden persönlich überprüft.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Schließen'),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: PrimalTextStyles.displayMd.copyWith(
            color: PrimalColors.primary,
          ),
        ),
        Text(label, style: PrimalTextStyles.caption),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: PrimalColors.textSecondary, size: 22),
      title: Text(label, style: PrimalTextStyles.labelLg),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 14,
        color: PrimalColors.textTertiary,
      ),
      onTap: onTap,
    );
  }
}
