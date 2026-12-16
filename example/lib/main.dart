import 'package:material_ui/material_ui.dart';

import 'single_controller/controller_test_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Signals Controller Demo',
      home: ControllerTestPage(),
    );
  }
}
