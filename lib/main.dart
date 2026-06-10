import 'core/config/config.dart';
import 'app.dart';
import 'core/shared/shared.dart';

void main() async {
  await AppConfig.init();
  runApp(const MainApp());
}
