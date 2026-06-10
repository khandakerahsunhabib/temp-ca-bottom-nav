import 'package:flutter/services.dart';
import '../shared/shared.dart';

import '../../features/dashboard/presentation/bloc/navigation_bloc.dart';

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
