import 'package:material_ui/material_ui.dart';

import 'demo_controller.dart';
import 'single_controller/controller_test_page.dart';
import 'single_controller/widgets/detail_test_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Signals Controller Demo',
      onGenerateRoute: (settings) => switch (settings.name) {
        '/' => MaterialPageRoute(
          builder: (context) => const ControllerTestPage(),
          settings: settings,
        ),
        '/detail' => MaterialPageRoute(
          builder: (context) {
            final controller = settings.arguments as DemoController;
            return DetailTestPage(controller: controller);
          },
          settings: settings,
        ),
        _ => null,
      },
    );
  }
}
