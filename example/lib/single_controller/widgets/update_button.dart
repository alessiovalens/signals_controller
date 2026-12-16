import 'package:material_ui/material_ui.dart';
import 'package:signals_controller/signals_controller.dart';

import '../../demo_controller.dart';

class UpdateButton extends StatelessWidget {
  const UpdateButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SignalSelector<DemoController, AsyncState<void>?>(
      selector: (context, controller) => controller.update.value,
      listener: (context, controller, value) {
        if (value is AsyncError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('An error has occurred: ${value.error}'),
              backgroundColor: Colors.red,
            ),
          );
        }

        if (value is AsyncData) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Update successful'),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      builder: (context, controller, value) => switch (value) {
        AsyncLoading() => const SizedBox(
          width: 48,
          height: 48,
          child: Center(child: CircularProgressIndicator.adaptive()),
        ),
        _ => Center(
          child: ElevatedButton(
            onPressed: () => controller.performUpdate('New Value'),
            child: const Text('Update'),
          ),
        ),
      },
    );
  }
}
