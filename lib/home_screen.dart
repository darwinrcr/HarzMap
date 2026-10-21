import 'package:flutter/material.dart';

/// Die Startansicht funktioniert ohne Internet oder weitere Dienste.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showAbout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: const Text('Schön, dass du da bist.'),
        content: const Text(
          'HarzMap wird dein Begleiter für die Harzregion. '
          'Entdecke künftig Sehenswürdigkeiten auf einer interaktiven '
          'Karte – Stadt für Stadt, in deinem Tempo.',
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('HarzMap')),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ExcludeSemantics(
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(36),
                      ),
                      child: Icon(
                        Icons.landscape_rounded,
                        size: 80,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'DEIN HARZ. DEIN TEMPO.',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.primary,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Der Harz wartet auf dich.',
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.7,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Verwinkelte Altstädte, besondere Ausblicke und '
                    'neue Lieblingsorte. Entdecke die Harzregion '
                    'mit HarzMap.',
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                  ),
                  const SizedBox(height: 28),
                  Card.filled(
                    margin: EdgeInsets.zero,
                    color: colors.surfaceContainerLow,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.explore_outlined, color: colors.primary),
                          const SizedBox(height: 12),
                          Text(
                            'Wir machen uns auf den Weg',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Die interaktive Karte und die Sehenswürdigkeiten '
                            'deiner Lieblingsstädte folgen bald.',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => _showAbout(context),
                    icon: const Icon(Icons.info_outline_rounded),
                    label: const Text('Über HarzMap'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
