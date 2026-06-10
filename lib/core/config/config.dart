import 'package:flutter/services.dart';
import '../shared/shared.dart';

part 'dependencies.dart';

class AppConfig {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    await _setupDependencies();
  }
}
