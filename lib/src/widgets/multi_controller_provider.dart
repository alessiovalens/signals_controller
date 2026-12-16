import 'package:provider/provider.dart';

import 'controller_provider.dart';

class MultiControllerProvider extends MultiProvider {
  MultiControllerProvider({
    super.key,
    required super.child,
    required List<ControllerProvider> providers,
  }) : super(providers: providers);
}
