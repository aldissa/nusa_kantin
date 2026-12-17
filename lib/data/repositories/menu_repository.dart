import '../../domain/models/menu_item.dart';

class MenuRepository {
  const MenuRepository();

  static const List<MenuItem> _items = [
    MenuItem(
      id: 'm1',
      nama: 'Nasi Goreng Kampus',
      kategori: 'Makanan',
      harga: 15000,
      deskripsi:
          'Nasi goreng spesial bumbu rempah dengan telur mata sapi, suwiran ayam, dan kerupuk renyah.',
    ),
    MenuItem(
      id: 'm2',
      nama: 'Ayam Geprek Sambal Matah',
      kategori: 'Makanan',
      harga: 18000,
      deskripsi:
          'Ayam crispy geprek disajikan bersama nasi hangat, sambal matah segar, dan lalapan.',
    ),
    MenuItem(
      id: 'm3',
      nama: 'Mie Ayam Bakso',
      kategori: 'Makanan',
      harga: 14000,
      deskripsi:
          'Mie kenyal dengan topping ayam kecap gurih, dua butir bakso sapi, sawi hijau, dan kuah kaldu.',
    ),
    MenuItem(
      id: 'm4',
      nama: 'Soto Ayam Lamongan',
      kategori: 'Makanan',
      harga: 16000,
      deskripsi:
          'Soto ayam kuah kuning gurih dengan taburan koya, telur rebus, bihun, dan perasan jeruk nipis.',
    ),
    MenuItem(
      id: 'd1',
      nama: 'Es Teh Manis',
      kategori: 'Minuman',
      harga: 5000,
      deskripsi:
          'Teh seduh melati pilihan dengan gula murni dan es batu kristal yang menyegarkan.',
    ),
    MenuItem(
      id: 'd2',
      nama: 'Es Jeruk Segar',
      kategori: 'Minuman',
      harga: 7000,
      deskripsi:
          'Perasan jeruk peras asli yang manis asam segar, cocok diminum saat siang di kampus.',
    ),
    MenuItem(
      id: 'd3',
      nama: 'Kopi Susu Gula Aren',
      kategori: 'Minuman',
      harga: 12000,
      deskripsi:
          'Perpaduan espresso house blend, susu segar creamy, dan gula aren organik.',
    ),
    MenuItem(
      id: 'c1',
      nama: 'Pisang Goreng Keju',
      kategori: 'Camilan',
      harga: 10000,
      deskripsi:
          'Pisang kepok goreng krispi dengan parutan keju melimpah dan saus cokelat manis.',
    ),
    MenuItem(
      id: 'c2',
      nama: 'Risoles Mayo',
      kategori: 'Camilan',
      harga: 8000,
      deskripsi:
          'Dua potong risoles isi smoked beef, telur rebus, dan saus mayones gurih.',
    ),
  ];

  // shortcut: static in-memory catalog; swap for API/database fetch when backend is ready.
  List<MenuItem> getMenuItems() => _items;
}
