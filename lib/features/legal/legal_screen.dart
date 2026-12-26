import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_button.dart';
import 'legal_content.dart';

class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final doc = legalBySlug(slug);
    if (doc == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Page not found')),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(doc.title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenPadding,
          0,
          AppSpacing.screenPadding,
          AppSpacing.xl,
        ),
        children: [
          Text(doc.title, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text('Last updated $kLegalUpdated', style: theme.textTheme.bodySmall),
          const SizedBox(height: AppSpacing.md),
          Text(doc.intro, style: theme.textTheme.bodyLarge),
          for (final s in doc.sections) ...[
            const SizedBox(height: AppSpacing.lg),
            Text(s.heading, style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(s.body, style: theme.textTheme.bodyMedium),
          ],
          if (doc.slug == 'support') ...[
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Copy support email',
              icon: Icons.copy_rounded,
              variant: AppButtonVariant.secondary,
              onPressed: () async {
                await Clipboard.setData(
                  const ClipboardData(text: kSupportEmail),
                );
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Email copied'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
