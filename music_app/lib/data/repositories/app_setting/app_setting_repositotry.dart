import 'package:music_app/model/settings/app_settings.dart';

abstract class AppSettingRepositotry {
  Future<AppSettings> load();
  Future<void> save(AppSettings settings);
}
