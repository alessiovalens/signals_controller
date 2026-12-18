import 'package:material_ui/material_ui.dart';
import 'package:signals_controller/signals_controller.dart';

import '../../demo_controller.dart';

class DetailTestPage extends StatelessWidget {
  const DetailTestPage({
    super.key,
    required this.controller,
  });

  final DemoController controller;

  @override
  Widget build(BuildContext context) {
    return ControllerProvider<DemoController>.value(
      value: controller,
      child: Scaffold(
        appBar: AppBar(title: const Text('Detail page')),
        body: Center(
          child: SignalBuilder(
            builder: (context) {
              final futureValue = context.read<DemoController>().futureData.value.value?.length ?? 0;
              final streamValue = context.read<DemoController>().streamData.value.value?.length ?? 0;
              return Text('Total items: ${futureValue + streamValue}');
            },
          ),
        ),
      ),
    );
  }
}
