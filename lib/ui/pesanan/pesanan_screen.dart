import 'package:flutter/material.dart';

import '../../domain/models/menu_item.dart';
import '../menu/menu_view_model.dart';

class PesananScreen extends StatelessWidget {
  const PesananScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  void _checkout(BuildContext context) {
    final total = formatRupiah(viewModel.totalHarga);
    viewModel.kosongkanPesanan();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pesanan ($total) berhasil dikirim ke kantin!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          final entries = viewModel.orderEntries;
          if (entries.isEmpty) {
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 64,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Belum ada pesanan',
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tambahkan makanan atau minuman dari halaman Menu.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final isSideBySide = constraints.maxWidth >= 520;

              final list = ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  final entry = entries[index];
                  return _OrderItemCard(
                    entry: entry,
                    onTambah: () => viewModel.tambahPesanan(entry.item),
                    onKurangi: () => viewModel.kurangiPesanan(entry.item),
                    onHapus: () => viewModel.hapusPesanan(entry.item),
                  );
                },
              );

              final summary = _OrderSummary(
                totalItems: viewModel.totalItemCount,
                totalHarga: viewModel.totalHarga,
                onClear: viewModel.kosongkanPesanan,
                onCheckout: () => _checkout(context),
              );

              if (isSideBySide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(flex: 3, child: list),
                    const VerticalDivider(width: 1),
                    Expanded(
                      flex: 2,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: summary,
                      ),
                    ),
                  ],
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: list),
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerLow,
                      border: Border(
                        top: BorderSide(
                          color: Theme.of(context).colorScheme.outlineVariant,
                        ),
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: summary,
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _OrderItemCard extends StatelessWidget {
  const _OrderItemCard({
    required this.entry,
    required this.onTambah,
    required this.onKurangi,
    required this.onHapus,
  });

  final OrderEntry entry;
  final VoidCallback onTambah;
  final VoidCallback onKurangi;
  final VoidCallback onHapus;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.item.nama,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${formatRupiah(entry.item.harga)} / porsi',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onHapus,
                  tooltip: 'Hapus ${entry.item.nama}',
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton.outlined(
                      onPressed: onKurangi,
                      tooltip: 'Kurangi ${entry.item.nama}',
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.remove),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        '${entry.jumlah}',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: onTambah,
                      tooltip: 'Tambah ${entry.item.nama}',
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
                Text(
                  formatRupiah(entry.subtotal),
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({
    required this.totalItems,
    required this.totalHarga,
    required this.onClear,
    required this.onCheckout,
  });

  final int totalItems;
  final int totalHarga;
  final VoidCallback onClear;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text('Total ($totalItems item)', style: textTheme.titleMedium),
            Text(
              formatRupiah(totalHarga),
              style: textTheme.titleLarge?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.end,
          children: [
            OutlinedButton(onPressed: onClear, child: const Text('Kosongkan')),
            FilledButton.icon(
              onPressed: onCheckout,
              icon: const Icon(Icons.check),
              label: const Text('Pesan Sekarang'),
            ),
          ],
        ),
      ],
    );
  }
}
