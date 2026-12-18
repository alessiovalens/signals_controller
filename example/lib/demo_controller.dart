import 'package:signals_controller/signals_controller.dart';

import 'demo_repository.dart';

class DemoController(DemoRepository repository) extends SignalController {
  final _data = futureSignal(repository.getData);
  final _dataStream = streamSignal(repository.getDataAsStream);
  final _update = asyncAction(repository.updateData);

  ReadonlySignal<AsyncState<List<String>>> get data => _data;

  ReadonlySignal<AsyncState<List<String>>> get dataStream => _dataStream;

  ReadonlySignal<AsyncState<void>?> get update => _update.state;

  Future<void> performUpdate(String value) async {
    await _update(value);
  }

  Future<void> refresh() async {
    await _data.refresh();
  }

  @override
  void dispose() {
    _data.dispose();
    _dataStream.dispose();
    _update.dispose();
    super.dispose();
  }
}
