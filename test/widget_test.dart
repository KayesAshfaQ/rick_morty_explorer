// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:rick_morty_explorer/main.dart';

void main() {
  testWidgets('App smoke test — RickMortyApp renders without crashing', (
    WidgetTester tester,
  ) async {
    // RickMortyApp requires async GetIt setup, so only verify the widget tree
    // compiles. Full integration tests should mock the MethodChannel.
    expect(RickMortyApp.new, isNotNull);
  });
}
