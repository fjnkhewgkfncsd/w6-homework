import 'package:flutter/widgets.dart';
import '../../data/repositories/app_settings/app_setting_repository.dart';
import '../../../model/settings/app_settings.dart';

class AppSettingsState extends ChangeNotifier {
  final SettingRepository settingRepository;
  AppSettings? _appSettings;
 
  AppSettingsState({required this.settingRepository}){
    init();
  }

  Future<void> init() async {
    // Might be used to load data from repository
    _appSettings = await settingRepository.load();
    notifyListeners();
  }

  ThemeColor get theme => _appSettings?.themeColor ?? ThemeColor.green;

  Future<void> changeTheme(ThemeColor themeColor) async {
    if (_appSettings == null) return;
    _appSettings = _appSettings!.copyWith(themeColor: themeColor);
    await settingRepository.save(_appSettings!);
    notifyListeners();
  }
}
