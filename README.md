# 🛍️ MyShop Mini

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)

**MyShop Mini** adalah rancangan aplikasi *e-commerce* berbasis Flutter yang mengusung desain **Modern Minimalis** dengan palet warna **Pastel**. Aplikasi ini dirancang dengan fokus pada *User Experience* (UX) yang responsif, menyesuaikan tampilan secara otomatis antara perangkat Mobile dan Desktop.

---

## ✨ Fitur Unggulan

* 📱 **Responsive Layout**: Adaptasi otomatis (List vs Grid) berdasarkan lebar layar.
* 🎨 **Modern UI**: Desain kartu (*Card*) dengan *soft shadow* dan sudut membulat.
* 📍 **Center Alignment**: Daftar produk selalu rapi di tengah menggunakan teknik `Wrap`.
* 🚀 **Hero Animation**: Transisi ikon yang halus antar halaman.
* 🔔 **Interactive Feedback**: Notifikasi pembelian yang elegan (*Floating SnackBar*).

---

## 🛠️ Analisis Widget & Teknis

Berikut adalah dokumentasi lengkap mengenai widget yang digunakan dalam membangun arsitektur aplikasi ini:

### 1. 🏗️ Widget Struktur & Navigasi Utama
*Membentuk kerangka dasar dan alur aplikasi.*

| Widget | Fungsi & Kegunaan |
| :--- | :--- |
| **`MaterialApp`** | **Root Application.** Mengatur tema global (warna pastel), font default, dan konfigurasi navigasi seluruh aplikasi. |
| **`Scaffold`** | **Kanvas Utama.** Menyediakan struktur standar halaman visual, tempat meletakkan `AppBar` (atas) dan `body` (tengah). |
| **`AppBar`** | **Header.** Baris judul di bagian atas. Dimodifikasi dengan `toolbarHeight` yang lebih tinggi di Home Page untuk menampung Judul dan Sub-judul secara estetis. |

### 2. 📐 Widget Layout & Responsivitas (Core Logic)
*Mengatur penyusunan elemen agar adaptif di berbagai ukuran layar.*

* **`LayoutBuilder`**
    > **Otak Responsivitas.** Widget ini membaca lebar layar perangkat (constraints). Kita menggunakannya untuk menentukan logika: *"Jika layar lebar (>600px), gunakan Grid 2 kolom. Jika sempit, gunakan List ke bawah."*

* **`ConstrainedBox`**
    > **Pembatas Ukuran.** Digunakan agar konten tidak melebar (gepeng) hingga ke ujung monitor pada layar PC yang sangat lebar. Kita membatasinya maks `1000px` agar konten tetap nyaman dilihat di tengah.

* **`Wrap`** *(Pengganti GridView)*
    > **Flow Layout.** Menyusun item produk ke samping, lalu otomatis turun ke bawah jika baris penuh.
    > * **Kenapa pakai ini?** Agar item bisa ditaruh di **Tengah** (`alignment: WrapAlignment.center`) secara alami. Hal ini sulit dilakukan oleh `GridView` biasa yang cenderung rata kiri dan menyisakan ruang kosong.

* **`SingleChildScrollView`**
    > **Scroll Engine.** Memberikan kemampuan *scrolling*. Wajib digunakan membungkus `Wrap` agar layar bisa digulir ke bawah jika jumlah produk melebihi tinggi layar.

### 3. 🎨 Widget Styling & Estetika
*Elemen yang memberikan sentuhan visual "Mahal" dan Cantik.*

* **`Container`**
    * **Fungsi:** Kotak serbaguna untuk *styling*.
    * **`BoxDecoration`**: Properti krusial untuk memberikan **Sudut Melengkung** (`borderRadius`) dan **Bayangan Halus** (`boxShadow`) agar kartu terlihat melayang (*floating effect*).

* **`Hero`**
    * **Fungsi:** Animasi transisi ajaib. Membuat ikon produk terlihat **"terbang" dan membesar** secara halus saat pengguna berpindah dari halaman List ke halaman Detail.

* **`Icon`**
    * **Fungsi:** Visualisasi kategori (misal: Burger, Gadget). Dibalut dengan `Container` transparan agar memiliki latar belakang warna soft yang senada.

### 4. 👆 Widget Interaksi & Feedback
*Menangani sentuhan pengguna dan respon balik aplikasi.*

* **`InkWell`**
    * **Fungsi:** Mendeteksi sentuhan pada menu Kategori. Memberikan efek visual **"cipratan air" (*ripple*)** saat ditekan, memberikan kesan responsif.

* **`GestureDetector`**
    * **Fungsi:** Mendeteksi sentuhan pada Produk. Kita menggunakan ini (bukan InkWell) karena menginginkan interaksi yang lebih simpel dan bersih tanpa efek *ripple* yang berlebihan menutupi gambar produk.

* **`ElevatedButton`**
    * **Fungsi:** Tombol utama "Beli Sekarang". Dikustomisasi bentuknya menjadi lonjong menggunakan `StadiumBorder` atau `RoundedRectangleBorder`.

* **`ScaffoldMessenger` & `SnackBar`**
    * **Fungsi:** Menampilkan notifikasi pop-up *"Produk berhasil dibeli"*.
    * **Modifikasi:** Menggunakan `behavior: SnackBarBehavior.floating` agar notifikasi **melayang** dengan margin, tidak menempel kaku di dasar layar.

---

## 📂 Struktur File

```text
lib/
├── core/
│   └── app_colors.dart      # 🎨 Palet Warna (Pastel)
├── models/
│   └── product.dart         # 📦 Model Data
├── data/
│   └── dataset.dart         # 📝 Dummy Data
├── screens/
│   ├── home_page.dart       # 🏠 Halaman Kategori
│   ├── product_list.dart    # 🛍️ Daftar Produk (Wrap)
│   └── product_detail.dart  # 🔎 Detail Produk
└── main.dart                # 🏁 Entry Point