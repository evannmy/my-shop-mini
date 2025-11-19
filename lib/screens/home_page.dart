import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../data/dataset.dart';
import 'product_list.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Makanan':
        return Icons.fastfood_rounded;
      case 'Minuman':
        return Icons.local_drink_rounded;
      case 'Elektronik':
        return Icons.devices_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  Color _getCategoryColor(int index) {
    List<Color> colors = [
      const Color(0xFFFFB7B2), // Pastel Pink
      const Color(0xFFAEC6CF), // Pastel Blue
      const Color(0xFFB9F6CA), // Pastel Green
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final categories = dummyData.keys.toList();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: Column(
          children: [
            const Text("MyShop Mini"),
            Text(
              "Temukan kebutuhanmu hari ini",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isWideScreen = constraints.maxWidth > 600;

          return Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1000),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  const Text(
                    "Kategori",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 15),
                  
                  Expanded(
                    child: isWideScreen
                        ? GridView.builder(
                            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 350,
                              childAspectRatio: 1.8,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 20,
                            ),
                            itemCount: categories.length,
                            itemBuilder: (ctx, index) => _buildModernCategoryCard(
                              context, 
                              categories[index], 
                              index
                            ),
                          )
                        : ListView.separated(
                            itemCount: categories.length,
                            separatorBuilder: (ctx, index) => const SizedBox(height: 15),
                            itemBuilder: (context, index) {
                              return _buildModernCategoryCard(
                                context, 
                                categories[index], 
                                index
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildModernCategoryCard(BuildContext context, String category, int index) {
    Color iconBgColor = _getCategoryColor(index);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductListPage(categoryName: category),
          ),
        );
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardSurface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE0E0E0).withOpacity(0.5),
              spreadRadius: 0,
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                color: iconBgColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                _getCategoryIcon(category),
                color: iconBgColor.withOpacity(1.0),
                size: 32,
              ),
            ),
            
            const SizedBox(width: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    category,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Lihat semua produk",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[400],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}