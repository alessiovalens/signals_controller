import 'package:signals_controller/signals_controller.dart';

import 'demo_repository.dart';

class DemoController(DemoRepository repository) extends SignalController {
  final _update = asyncAction(repository.updateData);
  final _futureData = futureSignal(repository.getData);
  final _streamData = streamSignal(repository.getDataAsStream);

  late final update = _update.state;
  late final futureData = _futureData.readonly();
  late final streamData = _streamData.readonly();

  Future<void> performUpdate(String value) async {
    await _update(value);
  }

  Future<void> refresh() async {
    await _futureData.refresh();
  }

  @override
  void dispose() {
    _futureData.dispose();
    _streamData.dispose();
    _update.dispose();
    super.dispose();
  }
}
