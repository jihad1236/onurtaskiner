import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/planner_profile_model.dart';

class OnboardingLocalDataSource {
  const OnboardingLocalDataSource(this._preferences);

  static const _key = 'onboarding_profile';

  final SharedPreferences _preferences;

  PlannerProfileModel? read() {
    final raw = _preferences.getString(_key);
    if (raw == null) return null;
    return PlannerProfileModel.fromJson(
      jsonDecode(raw) as Map<String, Object?>,
    );
  }

  Future<void> write(PlannerProfileModel profile) async {
    final saved = await _preferences.setString(
      _key,
      jsonEncode(profile.toJson()),
    );
    if (!saved) throw StateError('Profile was not saved');
  }
}
