import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/text_styles.dart';
import '../../core/theme/tokens.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _currentPage = 0;

  static const _pages = [
    _OnboardingPage(
      emoji: '🌾',
      title: 'Echte Quellen entdecken',
      body:
          'Hofläden, Milchautomaten, Direktvermarkter und Wildfleisch-Anbieter — '
          'alles an einem Ort. Sauber kuratiert, für die DACH-Region.',
    ),
    _OnboardingPage(
      emoji: '🗺',
      title: 'Finde was in deiner Nähe ist',
      body:
          'Karte und Liste in Echtzeit. Filter nach Rohmilch, Innereien, '
          'Wildfleisch, Demeter oder Bio — und finde genau was du suchst.',
    ),
    _OnboardingPage(
      emoji: '📰',
      title: 'Bleib informiert',
      body:
          'Neue Hofläden, saisonale Verfügbarkeit, Sortimentänderungen — '
          'Primal Location hält dich auf dem Laufenden.',
    ),
    _OnboardingPage(
      emoji: '🛡',
      title: 'Sicher & transparent',
      body:
          'Sicherheitshinweise für rohe tierische Produkte. Klare Datentransparenz. '
          'Vertrauenslevel für jeden Eintrag — damit du weißt, woher die Info kommt.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isLast = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: PrimalColors.bgBase,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(PrimalSpacing.md),
                child: TextButton(
                  onPressed: _complete,
                  child: Text(
                    'Überspringen',
                    style: PrimalTextStyles.labelMd.copyWith(
                      color: PrimalColors.textTertiary,
                    ),
                  ),
                ),
              ),
            ),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (_, i) => _pages[i],
              ),
            ),

            // Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (i) => AnimatedContainer(
                  duration: PrimalDuration.normal,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _currentPage ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _currentPage
                        ? PrimalColors.primary
                        : PrimalColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: PrimalSpacing.xl),

            // CTA
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: PrimalSpacing.xl),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLast
                      ? _complete
                      : () => _controller.nextPage(
                            duration: PrimalDuration.normal,
                            curve: Curves.easeInOut,
                          ),
                  child: Text(isLast ? 'Jetzt starten' : 'Weiter'),
                ),
              ),
            ),
            const SizedBox(height: PrimalSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Future<void> _complete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.onboardingDoneKey, true);
    if (mounted) context.go(AppRoutes.discover);
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.emoji,
    required this.title,
    required this.body,
  });

  final String emoji;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: PrimalSpacing.xxl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 72)),
          const SizedBox(height: PrimalSpacing.xl),
          Text(
            title,
            style: PrimalTextStyles.displayMd,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: PrimalSpacing.md),
          Text(
            body,
            style: PrimalTextStyles.bodyLg.copyWith(
              color: PrimalColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
