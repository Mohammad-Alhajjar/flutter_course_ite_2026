import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/storage/app_preferences.dart';

/// Tracks the active onboarding slide and persists completion.
class OnboardingCubit extends Cubit<int> {
  OnboardingCubit(this._preferences) : super(0);

  final AppPreferences _preferences;
  static const int slideCount = 3;

  void goToPage(int index) {
    final clamped = index.clamp(0, slideCount - 1);
    if (clamped != state) {
      emit(clamped);
    }
  }

  Future<void> completeOnboarding() async {
    await _preferences.setOnboardingCompleted(true);
  }
}
