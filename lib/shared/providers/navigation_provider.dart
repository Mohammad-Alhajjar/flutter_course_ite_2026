import 'package:flutter/foundation.dart';

import '../models/app_section.dart';

/// Holds the section shown in the admin shell.
class NavigationProvider extends ChangeNotifier {
  AppSection _currentSection = AppSection.dashboard;

  AppSection get currentSection => _currentSection;

  void select(AppSection section) {
    if (section == _currentSection) {
      return;
    }
    _currentSection = section;
    notifyListeners();
  }
}
