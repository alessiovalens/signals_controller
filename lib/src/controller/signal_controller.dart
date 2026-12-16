abstract class SignalController {
  var _disposed = false;

  bool get disposed => _disposed;

  void dispose() {
    _disposed = true;
  }
}
