import 'package:flutter/material.dart';

import '../../domain/models/menu_item.dart';
import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showDetailSheet(BuildContext context, MenuItem item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return ListenableBuilder(
          listenable: widget.viewModel,
          builder: (context, _) {
            return MenuDetail(
              item: item,
              jumlahPesanan: widget.viewModel.jumlahItem(item.id),
              onTambah: () => widget.viewModel.tambahPesanan(item),
              onKurangi: () => widget.viewModel.kurangiPesanan(item),
            );
          },
        );
      },
    );
  }

  Future<void> _showCompactSearch(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Cari menu'),
          content: TextField(
            controller: _searchController,
            autofocus: true,
            onChanged: (value) => setState(() => _query = value.trim()),
            textInputAction: TextInputAction.search,
            decoration: const InputDecoration(
              hintText: 'Nama makanan atau minuman',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                _searchController.clear();
                setState(() => _query = '');
                Navigator.pop(dialogContext);
              },
              child: const Text('Hapus'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Selesai'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, MenuViewModel viewModel) {
    final textTheme = Theme.of(context).textTheme;
    final largeText = MediaQuery.textScalerOf(context).scale(14) / 14 >= 1.5;

    final categories = SizedBox(
      height: largeText ? 64 : 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: viewModel.categories.length + (largeText ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == viewModel.categories.length) {
            return IconButton.filledTonal(
              tooltip: 'Cari menu',
              onPressed: () => _showCompactSearch(context),
              icon: const Icon(Icons.search_rounded),
            );
          }
          final category = viewModel.categories[index];
          final selected = viewModel.selectedCategory == category;
          return ChoiceChip(
            label: Text(category),
            selected: selected,
            showCheckmark: false,
            onSelected: (_) => viewModel.selectCategory(category),
            backgroundColor: Colors.white,
            selectedColor: const Color(0xFF075344),
            side: BorderSide(
              color: selected
                  ? const Color(0xFF075344)
                  : const Color(0xFFE5EAE6),
            ),
            labelStyle: TextStyle(
              color: selected ? Colors.white : const Color(0xFF58635E),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          );
        },
      ),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(18, largeText ? 10 : 18, 18, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!largeText) ...[
            Text(
              'Selamat datang 👋',
              style: textTheme.titleLarge?.copyWith(
                color: const Color(0xFF17352D),
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              'Lagi ingin menikmati apa hari ini?',
              style: textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF78837D),
              ),
            ),
            const SizedBox(height: 16),
          ],
          if (largeText) ...[categories, const SizedBox(height: 8)],
          if (!largeText)
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value.trim()),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Cari makanan atau minuman',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isEmpty
                    ? const Icon(Icons.tune_rounded, size: 20)
                    : IconButton(
                        tooltip: 'Hapus pencarian',
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.close_rounded),
                      ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: Color(0xFFE7ECE8)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: Color(0xFFE7ECE8)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(
                    color: Color(0xFF0B624D),
                    width: 1.5,
                  ),
                ),
              ),
            ),
          if (!largeText) ...[
            const SizedBox(height: 14),
            categories,
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _query.isEmpty ? 'Menu pilihan' : 'Hasil pencarian',
                    style: textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF17352D),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  '${viewModel.filteredItems.where(_matchesQuery).length} menu',
                  style: textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF78837D),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  bool _matchesQuery(MenuItem item) {
    final query = _query.toLowerCase();
    return query.isEmpty ||
        item.nama.toLowerCase().contains(query) ||
        item.kategori.toLowerCase().contains(query);
  }

  @override
  Widget build(BuildContext context) {
    final windowSize = getWindowSize(context);
    final isCompact = windowSize == WindowSize.compact;
    final viewModel = widget.viewModel;

    return SafeArea(
      child: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          final items = viewModel.filteredItems.where(_matchesQuery).toList();
          final selected = viewModel.selectedItem;
          final header = _buildHeader(context, viewModel);

          if (isCompact) {
            return MenuList(
              header: header,
              items: items,
              jumlahBuilder: (item) => viewModel.jumlahItem(item.id),
              onSelect: (item) {
                viewModel.selectMenu(item);
                _showDetailSheet(context, item);
              },
              onTambah: viewModel.tambahPesanan,
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: windowSize == WindowSize.expanded ? 3 : 5,
                child: MenuGrid(
                  header: header,
                  items: items,
                  selectedId: selected?.id,
                  jumlahBuilder: (item) => viewModel.jumlahItem(item.id),
                  onSelect: viewModel.selectMenu,
                  onTambah: viewModel.tambahPesanan,
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(
                flex: windowSize == WindowSize.expanded ? 2 : 4,
                child: selected == null
                    ? const Center(
                        child: Text('Pilih menu untuk melihat detail'),
                      )
                    : MenuDetail(
                        item: selected,
                        jumlahPesanan: viewModel.jumlahItem(selected.id),
                        onTambah: () => viewModel.tambahPesanan(selected),
                        onKurangi: () => viewModel.kurangiPesanan(selected),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
