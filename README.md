# 123230143 - Latihan Responsi

**Nama:** Danang Adiwibowo
**NIM:** 123230143
**Kelas:** IF-C
**Mata Kuliah:** Praktikum Teknologi Pemrograman Mobile

## Deskripsi Aplikasi

Aplikasi ini adalah platform e-commerce yang dibangun menggunakan Flutter. Mengadopsi arsitektur MVC (Model-View-Controller) yang dioptimalkan dengan GetX untuk State Management dan navigasi. Aplikasi ini menarik data produk secara dinamis dari API eksternal (DummyJSON) dan menggunakan Shared Preferences untuk _session_ pengguna, serta Hive sebagai local database untuk manajemen keranjang belanja yang dinamis.

## Fitur Utama & Pembaruan

1. **Custom Autentikasi & Session:**
   - Validasi: Username bebas, Password menggunakan NIM (123230143).
   - Sesi disimpan menggunakan `SharedPreferences`.
2. **Katalog Produk Dinamis (HTTP Request):** \* Menarik dan mem-parsing data JSON dari `https://dummyjson.com/products`.
3. **Detail Produk Terpadu:** \* Menampilkan informasi lengkap termasuk Kategori, Brand, Rating bintang, Harga, Deskripsi, dan sisa Stok.
   - Terdapat _counter_ untuk mengatur jumlah (_quantity_) sebelum dimasukkan ke keranjang.
4. **Smart Cart (Hive Database):** \* **Multi-user Ready:** Data keranjang dipisahkan secara ketat berdasarkan username yang sedang login.
   - **Auto-Accumulate:** Jika menambahkan produk yang sama, _quantity_ akan otomatis dijumlahkan dalam satu baris (tidak membuat baris ganda) dan divalidasi agar tidak melebihi stok ketersediaan API.
   - **Real-time Total:** Kalkulasi total harga belanjaan secara _real-time_ menggunakan `.obs` GetX.
5. **UI & Kustomisasi Tema Global:** \* Pengaturan `ThemeData` secara global pada `main.dart` untuk menyeragamkan warna `AppBar` dan `BottomNavigationBar`.
   - Halaman profil menampilkan _local asset image_ dan pesan khusus untuk Asisten Laboratorium.

## Struktur Folder Project (MVC - GetX)

- `lib/`
  - `controller/`: Logika bisnis dan _state management_ reaktif (contoh: `auth_controller.dart`, `cart_controller.dart` dengan fitur kalkulasi total).
  - `model/`: Struktur data _blueprint_ JSON dan model Hive (`product_model.dart`, `cart_model.dart`).
  - `routes/`: Konfigurasi rute dan _Dependency Injection_ menggunakan _Bindings_ (`app_routes.dart`, `app_pages.dart`).
  - `service/`: Penanganan HTTP Request nembak API eksternal.
  - `view/`
    - `pages/`: Halaman UI utama (`login_page.dart`, `home_page.dart`, `cart_page.dart`, `product_detail_page.dart`, `profile_page.dart`).
    - `widgets/`: Komponen UI modular (`product_card.dart`).
  - `main.dart`: Titik masuk program, inisialisasi Hive, penentuan initial route, dan konfigurasi _Global Theme_.

## Cara Menjalankan

Pastikan _dependencies_ sudah terunduh dengan baik, lalu jalankan command berikut di terminal:

1. flutter pub get
2. flutter run
