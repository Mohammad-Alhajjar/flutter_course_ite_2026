import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/localization/l10n_extension.dart';

/// Brand splash screen shown during startup initialization.
class SplashPage extends StatefulWidget {
  const SplashPage({
    super.key,
    required this.onFinished,
    this.delay = const Duration(milliseconds: 1400),
  });

  final VoidCallback onFinished;
  final Duration delay;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(widget.delay, () {
      if (mounted) {
        widget.onFinished();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final background = isDark
        ? AppColors.darkBackground
        : AppColors.forestGreen;
    final cardBackground = isDark ? AppColors.darkSurface : AppColors.deepGreen;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTokens.spaceLg,
            vertical: AppTokens.section,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  l10n.splashInstitutionLabel,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.sageGreen,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: cardBackground,
                      borderRadius: AppTokens.borderRadiusXl,
                      border: Border.all(
                        color: AppColors.sageGreen.withValues(alpha: 0.35),
                      ),
                    ),
                    child: const Icon(
                      Icons.menu_book_rounded,
                      size: 48,
                      color: AppColors.warmGold,
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  Text(
                    l10n.appName,
                    style: theme.textTheme.displayLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceXs),
                  Text(
                    l10n.splashSubtitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.sageGreen,
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppTokens.radiusFull),
                    child: SizedBox(
                      width: 144,
                      height: 6,
                      child: LinearProgressIndicator(
                        backgroundColor: cardBackground,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.warmGold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTokens.space3),
                  Text(
                    l10n.splashLoadingLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppColors.sageGreen,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
