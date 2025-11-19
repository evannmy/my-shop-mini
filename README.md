# MyShop Mini 🛍️

MyShop Mini adalah rancangan aplikasi *e-commerce* sederhana berbasis Flutter yang mengusung desain **Modern Minimalis** dengan palet warna **Pastel**. Aplikasi ini dirancang agar responsif, terlihat menarik di perangkat seluler (Mobile) maupun Desktop/Tablet.

## 📱 Fitur Utama
1.  **Home Page Responsif**: Menampilkan kategori produk yang beradaptasi antara tampilan *List* (Mobile) dan *Grid* (Desktop).
2.  **Product List (Center Layout)**: Menampilkan daftar produk menggunakan layout `Wrap` agar item selalu rapi di tengah layar.
3.  **Product Detail**: Halaman detail dengan animasi transisi ikon.
4.  **Hero Animation**: Efek visual halus saat berpindah antar halaman.

---

## 📂 Struktur Proyek

```text
lib/
├── core/
│   └── app_colors.dart      # Konfigurasi warna global (Pastel Palette)
├── models/
│   └── product.dart         # Definisi object data Produk
├── data/
│   └── dataset.dart         # Data dummy (Mock Data)
├── screens/
│   ├── home_page.dart       # Halaman Utama (Kategori)
│   ├── product_list.dart    # Halaman Daftar Produk
│   └── product_detail.dart  # Halaman Detail Produk
└── main.dart                # Entry point aplikasi