import 'package:material_ui/material_ui.dart';
import 'package:signals_controller/signals_controller.dart';

import '../../demo_controller.dart';

class DetailButton extends StatelessWidget {
  const DetailButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        final controller = context.read<DemoController>();
        Navigator.of(context).pushReplacementNamed('/detail', arguments: controller);
      },
      child: const Text('To detail'),
    );
  }
}
