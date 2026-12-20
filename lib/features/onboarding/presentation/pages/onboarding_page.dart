import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/onboarding_cubit.dart';

/// Three-slide onboarding flow matching the BookNest design reference.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await context.read<OnboardingCubit>().completeOnboarding();
    if (mounted) {
      widget.onCompleted();
    }
  }

  void _next(int currentPage) {
    if (currentPage < OnboardingCubit.slideCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
    } else {
      _finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final slides = <({String title, String description})>[
      (title: l10n.onboardingTitle1, description: l10n.onboardingDesc1),
      (title: l10n.onboardingTitle2, description: l10n.onboardingDesc2),
      (title: l10n.onboardingTitle3, description: l10n.onboardingDesc3),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTokens.spaceMd,
            vertical: AppTokens.spaceLg,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.menu_book_rounded, color: colorScheme.primary),
                      const SizedBox(width: AppTokens.spaceSm),
                      Text(
                        l10n.appName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: _finish,
                    child: Text(
                      l10n.skip,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 340),
                        child: AspectRatio(
                          aspectRatio: 4 / 3,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: AppTokens.borderRadiusXl,
                              border: Border.all(color: colorScheme.outline),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Image.asset(
                              AppAssets.onboardingLibrary,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                color: colorScheme.surfaceContainer,
                                child: Icon(
                                  Icons.local_library_rounded,
                                  size: 64,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceLg),
                    SizedBox(
                      height: 150,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: slides.length,
                        onPageChanged: context.read<OnboardingCubit>().goToPage,
                        itemBuilder: (context, index) {
                          final slide = slides[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppTokens.spaceSm,
                            ),
                            child: Column(
                              children: [
                                Text(
                                  slide.title,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.headlineLarge,
                                ),
                                const SizedBox(height: AppTokens.spaceSm),
                                Text(
                                  slide.description,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    BlocBuilder<OnboardingCubit, int>(
                      builder: (context, currentIndex) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(slides.length, (index) {
                            final active = index == currentIndex;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              margin: const EdgeInsets.symmetric(
                                horizontal: AppTokens.spaceXs,
                              ),
                              width: active ? 24 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: active
                                    ? colorScheme.primary
                                    : colorScheme.outline,
                                borderRadius: BorderRadius.circular(
                                  AppTokens.radiusFull,
                                ),
                              ),
                            );
                          }),
                        );
                      },
                    ),
                  ],
                ),
              ),
              BlocBuilder<OnboardingCubit, int>(
                builder: (context, currentIndex) {
                  final isLast = currentIndex == slides.length - 1;
                  return PrimaryButton(
                    label: isLast ? l10n.getStarted : l10n.next,
                    trailingIcon: Icons.arrow_forward_rounded,
                    onPressed: () => _next(currentIndex),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
