import 'package:music_app/data/repositories/app_setting/app_setting_repositotry.dart';
import 'package:music_app/model/settings/app_settings.dart';

class AppSettingRepositoryMock implements AppSettingRepositotry {
  AppSettings _settings = AppSettings(themeColor: ThemeColor.blue);

  @override
  Future<AppSettings> load() async {
    return _settings;
  }

  @override
  Future<void> save(AppSettings settings) async {
    _settings = settings;
  }
}
