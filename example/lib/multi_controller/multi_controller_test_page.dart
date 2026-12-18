import 'package:material_ui/material_ui.dart';
import 'package:signals_controller/signals_controller.dart';

import '../demo_controller.dart';
import '../demo_controller_2.dart';
import '../demo_repository.dart';

class MultiControllerTestPage extends StatelessWidget {
  const MultiControllerTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiControllerProvider(
      providers: [
        ControllerProvider<DemoController>(
          create: (context) => DemoController(DemoRepository()),
        ),
        ControllerProvider<DemoController2>(
          create: (context) => DemoController2(DemoRepository()),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Multi demo page')),
        body: Column(
          children: [
            Expanded(
              child: SignalBuilder(
                builder: (context) {
                  final data = context.read<DemoController>().futureData.value;
                  return switch (data) {
                    AsyncLoading() => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    AsyncError() => Text(
                      'An error has occurred: ${data.error}',
                    ),
                    AsyncData() => Column(
                      children: [
                        const Text('Future from first controller'),
                        Expanded(
                          child: ListView.builder(
                            itemCount: data.value.length,
                            itemBuilder: (context, index) =>
                                ListTile(title: Text(data.value[index])),
                          ),
                        ),
                      ],
                    ),
                  };
                },
              ),
            ),
            const SizedBox(height: 48),
            Expanded(
              child: SignalBuilder(
                builder: (context) {
                  final data = context.read<DemoController2>().dataStream.value;
                  return switch (data) {
                    AsyncLoading() => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    AsyncError() => Text(
                      'An error has occurred: ${data.error}',
                    ),
                    AsyncData() => Column(
                      children: [
                        const Text('Stream from second controller'),
                        Expanded(
                          child: ListView.builder(
                            itemCount: data.value.length,
                            itemBuilder: (context, index) =>
                                ListTile(title: Text(data.value[index])),
                          ),
                        ),
                      ],
                    ),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
