# NusaKantin

Aplikasi Flutter sederhana untuk menampilkan menu kantin kampus dan mengelola pesanan dengan desain responsif.

## Fitur Utama

- **Desain Responsif (`MediaQuery.sizeOf`)**:
  - **Compact (`< 600`)**: `NavigationBar` di bawah, daftar menu (`ListView.builder`), dan detail menu dalam modal bottom sheet.
  - **Medium (`600–839`)**: `NavigationRail` ringkas, grid menu (`SliverGridDelegateWithMaxCrossAxisExtent`), dan panel detail di samping daftar.
  - **Expanded (`>= 840`)**: `NavigationRail` diperluas (`extended: true`), grid menu, dan panel detail di samping daftar.
- **Adaptif terhadap Ukuran Induk (`LayoutBuilder`)**: Panel detail menu (`MenuDetail`) dan ringkasan pesanan (`PesananScreen`) menyesuaikan susunan kolom/baris sesuai ruang yang tersedia.
- **Aksesibilitas & Landscape**: Filter kategori menggunakan `Wrap`, konten dibungkus `SafeArea`, dan layout bebas overflow pada skala teks 200% maupun orientasi landscape.

## Struktur Folder

```text
lib/
├── main.dart
├── domain/
│   └── models/
│       └── menu_item.dart
├── data/
│   └── repositories/
│       └── menu_repository.dart
└── ui/
    ├── core/
    │   └── window_size.dart
    ├── menu/
    │   ├── menu_view_model.dart
    │   ├── menu_screen.dart
    │   └── widgets/
    │       ├── menu_list.dart
    │       ├── menu_grid.dart
    │       └── menu_detail.dart
    └── pesanan/
        └── pesanan_screen.dart
test/
└── widget/
    ├── responsive_layout_test.dart
    └── screenshots/
        ├── menu_hp.png
        ├── menu_tablet.png
        ├── pesanan_hp.png
        └── pesanan_tablet.png
```

## Menjalankan Aplikasi & Pengujian

Widget test memeriksa layout HP dan tablet dengan `tester.view.physicalSize`.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Screenshot

Screenshot di bawah diambil dari aplikasi yang berjalan pada viewport HP
(390 x 844) dan tablet (800 x 1100).

| Halaman | HP | Tablet |
|---|---|---|
| **Menu** | ![Halaman Menu di HP](test/widget/screenshots/menu_hp.png) | ![Halaman Menu di tablet](test/widget/screenshots/menu_tablet.png) |
| **Pesanan** | ![Halaman Pesanan di HP](test/widget/screenshots/pesanan_hp.png) | ![Halaman Pesanan di tablet](test/widget/screenshots/pesanan_tablet.png) |
