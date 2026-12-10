import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:userorient_flutter/src/utilities/build_context_extensions.dart';
import 'package:userorient_flutter/src/utilities/navigation.dart';
import 'package:userorient_flutter/userorient_flutter.dart';

void main() {
  tearDown(() {
    UserOrient.theme = null;
    debugDefaultTargetPlatformOverride = null;
  });

  for (final brightness in Brightness.values) {
    testWidgets('host color scheme is applied in $brightness', (tester) async {
      final scheme = ColorScheme.fromSeed(
        seedColor: Colors.green,
        brightness: brightness,
      );
      UserOrient.setTheme(
        light: UserOrientColors(colorScheme: scheme),
        dark: UserOrientColors(colorScheme: scheme),
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(colorScheme: scheme),
          home: Builder(
            builder: (context) {
              expect(context.backgroundColor, scheme.surface);
              expect(context.textColor, scheme.onSurface);
              expect(context.secondaryTextColor, scheme.onSurfaceVariant);
              expect(context.borderColor, scheme.outlineVariant);
              expect(context.buttonColor, scheme.primary);
              expect(context.buttonTextColor, scheme.onPrimary);
              expect(context.textFieldFillColor, scheme.surfaceContainerLowest);
              expect(context.tabsBackgroundColor, scheme.surfaceContainer);
              expect(context.skeletonColor, scheme.surfaceContainerHighest);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
    });
  }

  testWidgets('explicit background and accent keep precedence', (tester) async {
    final scheme = ColorScheme.fromSeed(seedColor: Colors.green);
    UserOrient.setTheme(
      light: UserOrientColors(
        colorScheme: scheme,
        backgroundColor: Colors.pink,
        accentColor: Colors.black,
      ),
      dark: null,
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            expect(context.backgroundColor, Colors.pink);
            expect(context.buttonColor, Colors.black);
            expect(context.buttonTextColor, Colors.white);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  });

  testWidgets('unset themes preserve the existing SDK palette', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light(),
        home: Builder(
          builder: (context) {
            expect(context.backgroundColor, Colors.white);
            expect(context.textColor, const Color(0xff2A2A2A));
            expect(context.buttonColor, const Color(0xff2A2A2A));
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  });

  testWidgets('root navigation retains a local theme override', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light(),
        home: Theme(
          data: ThemeData.dark(),
          child: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigation.push(
                context,
                Builder(
                  builder: (context) =>
                      Scaffold(body: Text(Theme.of(context).brightness.name)),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('dark'), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });
}
