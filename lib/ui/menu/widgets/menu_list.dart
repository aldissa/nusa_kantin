import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import 'menu_detail.dart';

class MenuList extends StatelessWidget {
  const MenuList({
    super.key,
    required this.items,
    required this.jumlahBuilder,
    required this.onSelect,
    required this.onTambah,
    this.header,
  });

  final List<MenuItem> items;
  final int Function(MenuItem item) jumlahBuilder;
  final ValueChanged<MenuItem> onSelect;
  final ValueChanged<MenuItem> onTambah;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        if (header != null) SliverToBoxAdapter(child: header),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final item = items[index];
              final qty = jumlahBuilder(item);

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => onSelect(item),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 76,
                          height: 76,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF3ED),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            kategoriIcon(item.kategori),
                            size: 38,
                            color: colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.nama,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleMedium?.copyWith(
                                  color: const Color(0xFF17352D),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                item.kategori,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                formatRupiah(item.harga),
                                style: textTheme.titleSmall?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        IconButton.filled(
                          onPressed: () => onTambah(item),
                          tooltip: 'Tambah ${item.nama}',
                          style: IconButton.styleFrom(
                            backgroundColor: colorScheme.primary,
                            foregroundColor: Colors.white,
                          ),
                          icon: qty > 0
                              ? Badge.count(
                                  count: qty,
                                  child: const Icon(Icons.add),
                                )
                              : const Icon(Icons.add),
                        ),
                      ],
                    ),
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
