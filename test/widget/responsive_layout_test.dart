import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nusa_kantin/main.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_detail.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_grid.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_list.dart';

void main() {
  void setScreenSize(
    WidgetTester tester,
    Size size, {
    double textScale = 1.0,
  }) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    });
  }

  testWidgets('Compact (HP) uses NavigationBar, MenuList, and bottom sheet MenuDetail', (
    tester,
  ) async {
    setScreenSize(tester, const Size(390, 844));
    await tester.pumpWidget(const NusaKantinApp());

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.byType(MenuList), findsOneWidget);
    expect(find.byType(MenuGrid), findsNothing);
    expect(find.byType(MenuDetail), findsNothing);

    // Tap menu item to open MenuDetail bottom sheet, then add to order
    await tester.tap(find.text('Nasi Goreng Kampus'));
    await tester.pumpAndSettle();
    expect(find.byType(MenuDetail), findsOneWidget);

    await tester.tap(find.text('Tambah ke Pesanan'));
    await tester.pumpAndSettle();

    // Close bottom sheet and open Pesanan tab
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();
    expect(find.text('Nasi Goreng Kampus'), findsOneWidget);
    expect(find.text('Rp 15.000'), findsWidgets);
  });

  testWidgets('Medium and Expanded (Tablet) use NavigationRail, MenuGrid, and side MenuDetail', (
    tester,
  ) async {
    // Medium (600 - 839)
    setScreenSize(tester, const Size(700, 1000));
    await tester.pumpWidget(const NusaKantinApp());

    expect(find.byType(NavigationBar), findsNothing);
    final mediumRail = tester.widget<NavigationRail>(
      find.byType(NavigationRail),
    );
    expect(mediumRail.extended, isFalse);
    expect(find.byType(MenuGrid), findsOneWidget);
    expect(find.byType(MenuDetail), findsOneWidget);

    final grid = tester.widget<SliverGrid>(find.byType(SliverGrid));
    expect(
      grid.gridDelegate,
      isA<SliverGridDelegateWithMaxCrossAxisExtent>(),
    );

    // Expanded (>= 840)
    setScreenSize(tester, const Size(1024, 768));
    await tester.pumpAndSettle();

    final expandedRail = tester.widget<NavigationRail>(
      find.byType(NavigationRail),
    );
    expect(expandedRail.extended, isTrue);
    expect(find.byType(MenuGrid), findsOneWidget);
    expect(find.byType(MenuDetail), findsOneWidget);
  });

  testWidgets('Category Wrap filters menu and no overflow in landscape with 200% text scale', (
    tester,
  ) async {
    // Landscape HP compact (< 600 wide, short height) with 200% text scale
    setScreenSize(tester, const Size(580, 360), textScale: 2.0);
    await tester.pumpWidget(NusaKantinApp(key: UniqueKey()));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Filter kategori Minuman
    await tester.tap(find.widgetWithText(ChoiceChip, 'Minuman'));
    await tester.pumpAndSettle();
    expect(find.text('Es Teh Manis'), findsOneWidget);
    expect(find.text('Nasi Goreng Kampus'), findsNothing);

    // Tambah pesanan lalu cek PesananScreen di landscape 200% text scale
    await tester.tap(find.byTooltip('Tambah Es Teh Manis'));
    await tester.pump();

    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();
    expect(find.text('Es Teh Manis'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Landscape medium width (667 x 375) with 200% text scale on Menu & Pesanan
    setScreenSize(tester, const Size(667, 375), textScale: 2.0);
    await tester.pumpWidget(NusaKantinApp(key: UniqueKey()));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -220));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Tambah Nasi Goreng Kampus'));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.receipt_long_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Nasi Goreng Kampus'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
