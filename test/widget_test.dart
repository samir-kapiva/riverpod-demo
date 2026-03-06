import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_project/main.dart';

void main() {
  testWidgets('App loads with ProviderScope', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: RiverpodDemoApp()));
    expect(find.text('Why Riverpod?'), findsWidgets);
  });
}
