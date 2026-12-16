import 'package:signals/signals.dart';

AsyncAction<T, K> asyncAction<T, K>(Future<T> Function(K param) fn) => AsyncAction<T, K>(fn);

class AsyncAction<T, K> {
  AsyncAction(this.action);

  final Future<T> Function(K param) action;
  final _state = signal<AsyncState<T>?>(null);

  ReadonlySignal<AsyncState<T>?> get state => _state;

  Future<void> call(K param) async {
    _state.value = .loading();
    try {
      final result = await action(param);
      _state.value = .data(result);
    } catch (e, s) {
      _state.value = .error(e, s);
    } finally {
      _state.value = null;
    }
  }

  void reset() => _state.value = null;

  void dispose() => _state.dispose();
}

AsyncAction0<T> asyncAction0<T>(Future<T> Function() fn) => AsyncAction0<T>(fn);

class AsyncAction0<T> {
  AsyncAction0(this.action);

  final Future<T> Function() action;
  final _state = signal<AsyncState<T>?>(null);

  ReadonlySignal<AsyncState<T>?> get state => _state;

  Future<void> call() async {
    _state.value = .loading();
    try {
      final result = await action();
      _state.value = .data(result);
    } catch (e, s) {
      _state.value = .error(e, s);
    } finally {
      _state.value = null;
    }
  }

  void reset() => _state.value = null;

  void dispose() => _state.dispose();
}

AsyncAction2<T, K, K2> asyncAction2<T, K, K2>(Future<T> Function(K first, K2 second) fn) =>
    AsyncAction2<T, K, K2>(fn);

class AsyncAction2<T, K, K2> {
  AsyncAction2(this.action);

  final Future<T> Function(K first, K2 second) action;
  final _state = signal<AsyncState<T>?>(null);

  ReadonlySignal<AsyncState<T>?> get state => _state;

  Future<void> call(K first, K2 second) async {
    _state.value = .loading();
    try {
      final result = await action(first, second);
      _state.value = .data(result);
    } catch (e, s) {
      _state.value = .error(e, s);
    } finally {
      _state.value = null;
    }
  }

  void reset() => _state.value = null;

  void dispose() => _state.dispose();
}
