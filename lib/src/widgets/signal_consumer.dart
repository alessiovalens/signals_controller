import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:signals/signals_flutter.dart';

import '../controller/signal_controller.dart';

class SignalConsumer<T extends SignalController> extends StatelessWidget {
  const SignalConsumer({
    super.key,
    this.listener,
    required this.builder,
  });

  final void Function(BuildContext context, T controller)? listener;
  final Widget Function(BuildContext context, T controller) builder;

  @override
  Widget build(BuildContext context) {
    final controller = context.read<T>();
    return SignalEffect(
      effect: listener != null ? (context) => listener!(context, controller) : null,
      child: SignalBuilder(builder: (context) => builder(context, controller)),
    );
  }
}
