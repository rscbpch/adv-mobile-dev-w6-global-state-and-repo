import 'package:flutter/widgets.dart';
import '../../data/repositories/app_setting/app_setting_repositotry.dart';
import '../../model/settings/app_settings.dart';

class AppSettingsState extends ChangeNotifier {

  final AppSettingRepositotry _repository;
  AppSettings? _appSettings;

  AppSettingsState({required AppSettingRepositotry repository})
      : _repository = repository;

  Future<void> init() async {
    _appSettings = await _repository.load();
    notifyListeners();
  }

  ThemeColor get theme => _appSettings?.themeColor ?? ThemeColor.blue;

  Future<void> changeTheme(ThemeColor themeColor) async {
    if (_appSettings == null) return;
    _appSettings = _appSettings!.copyWith(themeColor: themeColor);
    await _repository.save(_appSettings!);
    notifyListeners();
  }
}
