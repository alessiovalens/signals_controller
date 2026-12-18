import 'package:material_ui/material_ui.dart';
import 'package:signals_controller/signals_controller.dart';

import '../../demo_controller.dart';

class TotalCount extends StatelessWidget {
  const TotalCount({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalConsumer<DemoController>(
      listener: (context, controller) {
        final streamValue = controller.streamData.value;
        if (streamValue is AsyncData && streamValue.value?.length == 10) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Stream has reached 10 elements'),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      builder: (context, controller) {
        final futureValue = controller.futureData.value.value?.length ?? 0;
        final streamValue = controller.streamData.value.value?.length ?? 0;
        return Text('Total items: ${futureValue + streamValue}');
      },
    );
  }
}
