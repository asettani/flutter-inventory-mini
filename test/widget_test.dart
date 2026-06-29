import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_inventory_mini/main.dart';

void main() {
  testWidgets('low stock filter shows only items with stock <= 3',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: InventoryScreen()));

    // All 5 products visible initially
    expect(find.text('Widget A'), findsOneWidget);
    expect(find.text('Widget D'), findsOneWidget);
    expect(find.text('Widget E'), findsOneWidget);

    // Tap low-stock toggle
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    // Widget A (stock 12) should be hidden
    expect(find.text('Widget A'), findsNothing);
    // Low-stock items remain
    expect(find.text('Widget B'), findsOneWidget);
    expect(find.text('Widget D'), findsOneWidget);
    expect(find.text('Widget E'), findsOneWidget);
  });

  testWidgets('decrement does not allow stock to go below zero', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: InventoryScreen()));

    // Widget D has stock 0 — find its minus button and tap twice
    final removeButtons = find.byIcon(Icons.remove);
    expect(removeButtons, findsNWidgets(5));

    // Widget D is index 3 in the list, its minus button is the 4th one
    await tester.tap(removeButtons.at(3));
    await tester.pump();

    // Stock should still be 0, not -1
    // The cell showing "0" should still exist (find it among the stock texts)
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('summary shows correct visible count after filtering',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: InventoryScreen()));

    // Initially shows "Showing 5 / 5"
    expect(find.text('Showing 5 / 5'), findsOneWidget);

    // Tap low-stock toggle
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    // Should show "Showing 3 / 5" (only items B, D, E with stock <= 3)
    expect(find.text('Showing 3 / 5'), findsOneWidget);
  });
}
