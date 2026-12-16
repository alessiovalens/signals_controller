import 'package:material_ui/material_ui.dart';
import 'package:signals_controller/signals_controller.dart';

import '../demo_controller.dart';
import '../demo_repository.dart';
import 'widgets/detail_button.dart';
import 'widgets/future_example.dart';
import 'widgets/stream_example.dart';
import 'widgets/total_count.dart';
import 'widgets/update_button.dart';

class ControllerTestPage extends StatelessWidget {
  const ControllerTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ControllerProvider<DemoController>(
      create: (context) => DemoController(DemoRepository()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Demo page')),
        body: const Column(
          children: [
            FutureExample(),
            SizedBox(height: 48),
            StreamExample(),
            SafeArea(
              child: Row(
                spacing: 16,
                mainAxisAlignment: .center,
                children: [
                  TotalCount(),
                  UpdateButton(),
                  DetailButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
