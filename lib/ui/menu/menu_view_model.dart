import 'package:flutter/foundation.dart';

import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

class OrderEntry {
  const OrderEntry({required this.item, required this.jumlah});

  final MenuItem item;
  final int jumlah;

  int get subtotal => item.harga * jumlah;
}

class MenuViewModel extends ChangeNotifier {
  MenuViewModel({MenuRepository repository = const MenuRepository()})
    : _items = repository.getMenuItems() {
    if (_items.isNotEmpty) {
      _selectedItem = _items.first;
    }
  }

  final List<MenuItem> _items;
  String _selectedCategory = 'Semua';
  MenuItem? _selectedItem;
  final Map<String, int> _quantities = {};

  List<String> get categories {
    final unique = <String>{for (final item in _items) item.kategori};
    return ['Semua', ...unique];
  }

  String get selectedCategory => _selectedCategory;

  List<MenuItem> get filteredItems {
    if (_selectedCategory == 'Semua') return _items;
    return _items.where((item) => item.kategori == _selectedCategory).toList();
  }

  MenuItem? get selectedItem => _selectedItem;

  List<OrderEntry> get orderEntries {
    final entries = <OrderEntry>[];
    for (final item in _items) {
      final qty = _quantities[item.id] ?? 0;
      if (qty > 0) {
        entries.add(OrderEntry(item: item, jumlah: qty));
      }
    }
    return entries;
  }

  int get totalItemCount =>
      _quantities.values.fold(0, (sum, count) => sum + count);

  int get totalHarga {
    var total = 0;
    for (final item in _items) {
      total += item.harga * (_quantities[item.id] ?? 0);
    }
    return total;
  }

  int jumlahItem(String id) => _quantities[id] ?? 0;

  void selectCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    final currentFiltered = filteredItems;
    if (currentFiltered.isNotEmpty &&
        (_selectedItem == null || !currentFiltered.contains(_selectedItem))) {
      _selectedItem = currentFiltered.first;
    }
    notifyListeners();
  }

  void selectMenu(MenuItem item) {
    if (_selectedItem?.id == item.id) return;
    _selectedItem = item;
    notifyListeners();
  }

  void tambahPesanan(MenuItem item) {
    _quantities[item.id] = (_quantities[item.id] ?? 0) + 1;
    notifyListeners();
  }

  void kurangiPesanan(MenuItem item) {
    final current = _quantities[item.id] ?? 0;
    if (current <= 1) {
      _quantities.remove(item.id);
    } else {
      _quantities[item.id] = current - 1;
    }
    notifyListeners();
  }

  void hapusPesanan(MenuItem item) {
    if (_quantities.remove(item.id) != null) {
      notifyListeners();
    }
  }

  void kosongkanPesanan() {
    if (_quantities.isEmpty) return;
    _quantities.clear();
    notifyListeners();
  }
}
