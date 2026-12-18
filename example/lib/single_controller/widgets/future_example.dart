import 'package:material_ui/material_ui.dart';
import 'package:signals_controller/signals_controller.dart';

import '../../demo_controller.dart';

class FutureExample extends StatelessWidget {
  const FutureExample({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        final data = context.read<DemoController>().futureData.value;
        return switch (data) {
          AsyncLoading() => const Center(child: CircularProgressIndicator.adaptive()),
          AsyncError() => Text('An error has occurred: ${data.error}'),
          AsyncData() => RefreshIndicator.adaptive(
            onRefresh: context.read<DemoController>().refresh,
            child: ListView.builder(
              itemCount: data.value.length,
              itemBuilder: (context, index) => ListTile(title: Text(data.value[index])),
            ),
          ),
        };
      },
    );
  }
}
