import 'package:material_ui/material_ui.dart';
import 'package:signals_controller/signals_controller.dart';

import '../../demo_controller.dart';

class StreamExample extends StatelessWidget {
  const StreamExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SignalBuilder(
        builder: (context) {
          final data = context.read<DemoController>().dataStream.value;
          return switch (data) {
            AsyncLoading() => const Center(child: CircularProgressIndicator()),
            AsyncError() => Text('An error has occurred: ${data.error}'),
            AsyncData() => Column(
              crossAxisAlignment: .start,
              children: [
                const Padding(
                  padding: .only(left: 16),
                  child: Text('Data from stream'),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: data.value.length,
                    itemBuilder: (context, index) => ListTile(
                      title: Text(data.value[index]),
                    ),
                  ),
                ),
              ],
            ),
          };
        },
      ),
    );
  }
}
