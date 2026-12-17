import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'ui/core/window_size.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/pesanan/pesanan_screen.dart';

void main() {
  runApp(const NusaKantinApp());
}

class NusaKantinApp extends StatelessWidget {
  const NusaKantinApp({super.key});

  @override
  Widget build(BuildContext context) {
    const forest = Color(0xFF064B3D);
    const canvas = Color(0xFFF5F7F4);

    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: forest, surface: canvas),
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        appBarTheme: const AppBarTheme(
          backgroundColor: forest,
          foregroundColor: Colors.white,
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE9EEE9)),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFDCEFE7),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            return TextStyle(
              color: states.contains(WidgetState.selected)
                  ? forest
                  : const Color(0xFF77827D),
              fontSize: 12,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
            );
          }),
        ),
      ),
      home: const NusaKantinHome(),
    );
  }
}

class NusaKantinHome extends StatefulWidget {
  const NusaKantinHome({super.key});

  @override
  State<NusaKantinHome> createState() => _NusaKantinHomeState();
}

class _NusaKantinHomeState extends State<NusaKantinHome> {
  final MenuViewModel _viewModel = MenuViewModel();
  int _selectedIndex = 0;

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Widget _buildPesananIcon({required bool selected}) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final count = _viewModel.totalItemCount;
        final icon = Icon(
          selected ? Icons.receipt_long : Icons.receipt_long_outlined,
        );
        if (count == 0) return icon;
        return Badge.count(count: count, child: icon);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final windowSize = getWindowSize(context);
    final isCompact = windowSize == WindowSize.compact;

    final body = _selectedIndex == 0
        ? MenuScreen(viewModel: _viewModel)
        : PesananScreen(viewModel: _viewModel);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(Icons.restaurant_menu, size: 21),
            ),
            const SizedBox(width: 11),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _selectedIndex == 0 ? 'NusaKantin' : 'Pesanan Saya',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  _selectedIndex == 0
                      ? 'Temukan menu favoritmu'
                      : 'Pesanan kantin kamu',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.76),
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: isCompact
          ? body
          : Row(
              children: [
                SafeArea(
                  right: false,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: SizedBox(
                          height: math.max(constraints.maxHeight, 260),
                          child: NavigationRail(
                            extended: windowSize == WindowSize.expanded,
                            selectedIndex: _selectedIndex,
                            onDestinationSelected: (index) {
                              setState(() => _selectedIndex = index);
                            },
                            destinations: [
                              const NavigationRailDestination(
                                icon: Icon(Icons.restaurant_menu_outlined),
                                selectedIcon: Icon(Icons.restaurant_menu),
                                label: Text('Menu'),
                              ),
                              NavigationRailDestination(
                                icon: _buildPesananIcon(selected: false),
                                selectedIcon: _buildPesananIcon(selected: true),
                                label: const Text('Pesanan'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            ),
      bottomNavigationBar: isCompact
          ? NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() => _selectedIndex = index);
              },
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.restaurant_menu_outlined),
                  selectedIcon: Icon(Icons.restaurant_menu),
                  label: 'Menu',
                ),
                NavigationDestination(
                  icon: _buildPesananIcon(selected: false),
                  selectedIcon: _buildPesananIcon(selected: true),
                  label: 'Pesanan',
                ),
              ],
            )
          : null,
    );
  }
}
