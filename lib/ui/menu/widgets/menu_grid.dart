import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import 'menu_detail.dart';

class MenuGrid extends StatelessWidget {
  const MenuGrid({
    super.key,
    required this.items,
    required this.selectedId,
    required this.jumlahBuilder,
    required this.onSelect,
    required this.onTambah,
    this.header,
  });

  final List<MenuItem> items;
  final String? selectedId;
  final int Function(MenuItem item) jumlahBuilder;
  final ValueChanged<MenuItem> onSelect;
  final ValueChanged<MenuItem> onTambah;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final textScale = (MediaQuery.textScalerOf(context).scale(14) / 14).clamp(
      1.0,
      2.5,
    );
    final cardExtent = 228.0 + (textScale - 1.0) * 110.0;

    return CustomScrollView(
      slivers: [
        if (header != null) SliverToBoxAdapter(child: header),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 250,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: cardExtent,
            ),
            delegate: SliverChildBuilderDelegate((context, index) {
              final item = items[index];
              final isSelected = item.id == selectedId;
              final qty = jumlahBuilder(item);

              return Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: isSelected
                      ? BorderSide(color: colorScheme.primary, width: 1.5)
                      : const BorderSide(color: Color(0xFFE9EEE9)),
                ),
                child: InkWell(
                  onTap: () => onSelect(item),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFDCEFE7)
                                : const Color(0xFFEAF3ED),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Icon(
                                  kategoriIcon(item.kategori),
                                  size: 54,
                                  color: colorScheme.primary,
                                ),
                              ),
                              Positioned(
                                left: 9,
                                top: 9,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.88),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    item.kategori,
                                    style: textTheme.labelSmall?.copyWith(
                                      color: colorScheme.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 0, 8, 10),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.nama,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.titleSmall?.copyWith(
                                      color: const Color(0xFF17352D),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    formatRupiah(item.harga),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.primary,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 4),
                            IconButton.filled(
                              onPressed: () => onTambah(item),
                              tooltip: 'Tambah ${item.nama}',
                              visualDensity: VisualDensity.compact,
                              style: IconButton.styleFrom(
                                backgroundColor: colorScheme.primary,
                                foregroundColor: Colors.white,
                              ),
                              icon: qty > 0
                                  ? Badge.count(
                                      count: qty,
                                      child: const Icon(Icons.add, size: 18),
                                    )
                                  : const Icon(Icons.add, size: 18),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }, childCount: items.length),
          ),
        ),
      ],
    );
  }
}
