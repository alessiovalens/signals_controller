class DemoRepository {
  /// Simulate fetching data from server as future
  Future<List<String>> getData() async {
    await Future.delayed(const Duration(seconds: 2));
    return List.generate(10, (index) => 'Item n. $index');
  }

  /// Simulate fetching data from server as stream
  Stream<List<String>> getDataAsStream() {
    return Stream.periodic(
      const Duration(seconds: 2),
      (count) => List.generate(count, (index) => 'Item n. $index'),
    );
  }

  /// Simulate updating data to server
  Future<void> updateData(String value) async {
    await Future.delayed(const Duration(seconds: 2));
  }
}
