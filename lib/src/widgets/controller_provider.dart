import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../controller/signal_controller.dart';

class ControllerProvider<T extends SignalController> extends SingleChildStatelessWidget {
  const ControllerProvider({
    super.key,
    super.child,
    required this.create,
  }) : value = null;

  const ControllerProvider.value({
    super.key,
    super.child,
    required this.value,
  }) : create = null;

  final Create<T>? create;
  final T? value;

  @override
  Widget buildWithChild(BuildContext context, Widget? child) {
    if (value != null) {
      return InheritedProvider<T>.value(value: value!, child: child);
    }
    return InheritedProvider<T>(
      create: create,
      dispose: (_, controller) => controller.dispose(),
      child: child,
    );
  }
}

extension ControllerContextExt on BuildContext {
  T read<T extends SignalController>() => Provider.of<T>(this, listen: false);
}
