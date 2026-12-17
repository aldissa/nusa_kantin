import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';

IconData kategoriIcon(String kategori) {
  return switch (kategori) {
    'Makanan' => Icons.rice_bowl_outlined,
    'Minuman' => Icons.local_cafe_outlined,
    'Camilan' => Icons.bakery_dining_outlined,
    _ => Icons.restaurant_menu,
  };
}

class MenuDetail extends StatelessWidget {
  const MenuDetail({
    super.key,
    required this.item,
    required this.jumlahPesanan,
    required this.onTambah,
    required this.onKurangi,
  });

  final MenuItem item;
  final int jumlahPesanan;
  final VoidCallback onTambah;
  final VoidCallback onKurangi;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 360;

        final badge = Container(
          width: isWide ? 72 : 56,
          height: isWide ? 72 : 56,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            kategoriIcon(item.kategori),
            size: isWide ? 36 : 28,
            color: colorScheme.onPrimaryContainer,
          ),
        );

        final titleBlock = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Chip(
              label: Text(item.kategori),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
            ),
            const SizedBox(height: 6),
            Text(
              item.nama,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              formatRupiah(item.harga),
              style: textTheme.titleMedium?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    badge,
                    const SizedBox(width: 16),
                    Expanded(child: titleBlock),
                  ],
                )
              else ...[
                Align(alignment: Alignment.centerLeft, child: badge),
                const SizedBox(height: 12),
                titleBlock,
              ],
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 12),
              Text(
                'Deskripsi',
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(item.deskripsi, style: textTheme.bodyMedium),
              const SizedBox(height: 24),
              if (jumlahPesanan == 0)
                FilledButton.icon(
                  onPressed: onTambah,
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Tambah ke Pesanan'),
                )
              else
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    Text(
                      'Di pesanan: $jumlahPesanan',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton.outlined(
                          onPressed: onKurangi,
                          tooltip: 'Kurangi jumlah',
                          icon: const Icon(Icons.remove),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '$jumlahPesanan',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton.filled(
                          onPressed: onTambah,
                          tooltip: 'Tambah jumlah',
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}
