import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  // Fungsi untuk menampilkan Feedback (SnackBar)
  void _showSuccessMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "${product.name} berhasil dibeli!",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.textDark, // Warna gelap agar kontras dengan background pastel
        behavior: SnackBarBehavior.floating, // Membuat snackbar "melayang"
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15), // Sudut membulat
        ),
        margin: const EdgeInsets.all(20), // Jarak dari tepi layar
        duration: const Duration(seconds: 2), // Lama muncul
        action: SnackBarAction(
          label: 'BATAL',
          textColor: AppColors.accent,
          onPressed: () {
            // Aksi jika user menekan tombol batal (opsional)
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isWideScreen = constraints.maxWidth > 800;

          Widget content = Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- BAGIAN ICON ---
              Center(
                child: Container(
                  padding: const EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Hero(
                    tag: product.name,
                    child: Icon(product.icon, size: 120, color: AppColors.primary),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              
              // --- BAGIAN TEXT ---
              Text(
                product.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                product.price,
                style: const TextStyle(
                  fontSize: 24,
                  color: AppColors.accent,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 50),
              
              // --- BAGIAN TOMBOL DENGAN FEEDBACK ---
              SizedBox(
                width: 200, // Lebar tombol
                height: 55, // Tinggi tombol
                child: ElevatedButton(
                  onPressed: () {
                    // Panggil fungsi feedback di sini
                    _showSuccessMessage(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 5, // Memberi efek bayangan saat melayang
                    shadowColor: AppColors.primary.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)
                    ),
                  ),
                  child: const Text(
                    "Beli Sekarang", 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                  ),
                ),
              )
            ],
          );

          if (isWideScreen) {
            // Layout Desktop (Horizontal)
            return Center(
              child: SizedBox(
                width: 1000,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: content),
                  ],
                ),
              ),
            );
          } else {
            // Layout Mobile (Vertical + Scrollable)
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 30), // Jarak aman bawah
                child: content,
              ),
            );
          }
        },
      ),
    );
  }
}