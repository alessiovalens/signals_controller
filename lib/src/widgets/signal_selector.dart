import 'package:material_ui/material_ui.dart';

import '../../signals_controller.dart';

class SignalSelector<T extends SignalController, S> extends StatelessWidget {
  const SignalSelector({
    super.key,
    this.listener,
    required this.selector,
    required this.builder,
  });

  final S Function(BuildContext context, T controller) selector;
  final Widget Function(BuildContext context, T controller, S value) builder;
  final void Function(BuildContext context, T controller, S value)? listener;

  @override
  Widget build(BuildContext context) {
    return SignalConsumer<T>(
      listener: (context, controller) {
        if (listener != null) {
          listener!(
            context,
            controller,
            selector(context, controller),
          );
        }
      },
      builder: (context, controller) {
        return builder(
          context,
          controller,
          selector(context, controller),
        );
      },
    );
  }
}
