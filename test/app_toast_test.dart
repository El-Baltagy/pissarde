import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/shared/widgets/app_toast.dart';
import 'package:newf/core/theming/app_theme.dart';

void main() {
  tearDown(() {
    AppToast.dismissImmediately();
  });

  Widget buildTestApp({
    required Widget Function(BuildContext context) builder,
    ThemeMode themeMode = ThemeMode.light,
  }) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: Scaffold(
        body: Builder(builder: builder),
      ),
    );
  }

  testWidgets('shows success toast and auto-dismisses after duration', (tester) async {
    await tester.pumpWidget(
      buildTestApp(
        builder: (context) => ElevatedButton(
          onPressed: () => context.showToast('Saved successfully'),
          child: const Text('Trigger'),
        ),
      ),
    );

    await tester.tap(find.text('Trigger'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Saved successfully'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Saved successfully'), findsNothing);
  });

  testWidgets('shows error toast when isSuccess is false', (tester) async {
    await tester.pumpWidget(
      buildTestApp(
        themeMode: ThemeMode.dark,
        builder: (context) => ElevatedButton(
          onPressed: () => context.showToast(
            'Something went wrong',
            isSuccess: false,
            gravity: ToastGravity.TOP,
          ),
          child: const Text('TriggerError'),
        ),
      ),
    );

    await tester.tap(find.text('TriggerError'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.byIcon(Icons.error_rounded), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Something went wrong'), findsNothing);
  });

  testWidgets('ignores null or blank messages', (tester) async {
    await tester.pumpWidget(
      buildTestApp(
        builder: (context) => Column(
          children: [
            ElevatedButton(
              onPressed: () => context.showToast(null),
              child: const Text('NullToast'),
            ),
            ElevatedButton(
              onPressed: () => context.showToast('   '),
              child: const Text('BlankToast'),
            ),
          ],
        ),
      ),
    );

    await tester.tap(find.text('NullToast'));
    await tester.pump();
    expect(find.byIcon(Icons.check_circle_rounded), findsNothing);

    await tester.tap(find.text('BlankToast'));
    await tester.pump();
    expect(find.byIcon(Icons.check_circle_rounded), findsNothing);
  });

  testWidgets('replaces active toast and keeps background tappable', (tester) async {
    int taps = 0;

    await tester.pumpWidget(
      buildTestApp(
        builder: (context) => Column(
          children: [
            ElevatedButton(
              onPressed: () => context.showToast('First toast'),
              child: const Text('First'),
            ),
            ElevatedButton(
              onPressed: () => context.showToast('Second toast'),
              child: const Text('Second'),
            ),
            ElevatedButton(
              onPressed: () => taps++,
              child: const Text('Counter'),
            ),
          ],
        ),
      ),
    );

    await tester.tap(find.text('First'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('First toast'), findsOneWidget);

    await tester.tap(find.text('Counter'));
    expect(taps, 1);

    await tester.tap(find.text('Second'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('First toast'), findsNothing);
    expect(find.text('Second toast'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
