class MenuItem {
  const MenuItem({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.deskripsi,
  });

  final String id;
  final String nama;
  final String kategori;
  final int harga;
  final String deskripsi;
}

String formatRupiah(int nominal) {
  final digits = nominal.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(digits[i]);
  }
  return nominal < 0 ? '-Rp $buffer' : 'Rp $buffer';
}
