import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  // Entrypoint for the ecommerce showcase screen.
  runApp(const LofiEcommerceApp());
}

// ==========================================
// 1. CONFIGURATION & COLOR PALETTE
// ==========================================
class LofiPalette {
  static const Color backgroundBeige = Color(0xFFF2EEE6); // UI base beige
  static const Color surfaceBeige = Color(0xFFE8E3DD); // Illus base beige
  static const Color primaryCharcoal = Color(
    0xFF2F3035,
  ); // Main text, lines, active nav
  static const Color accentOrange = Color(
    0xFFD98641,
  ); // Accent for price, CTA, tags
  static const Color secondaryNavy = Color(
    0xFF2A3859,
  ); // Secondary accent, categories
  static const Color textCharcoal = Color(0xFF382C1F); // Editorial text
  static const Color textSecondary = Color(0xFF4F4F4F);
  static const Color tagBg = Color(0xFFE8E6E1); // Status chip background
  static const Color white = Colors.white;
}

const double kBorderRadius = 12.0;

class LofiEcommerceApp extends StatelessWidget {
  const LofiEcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lofi Xưa Nay',
      theme: ThemeData(
        scaffoldBackgroundColor: LofiPalette.backgroundBeige,
        textTheme:
            GoogleFonts.beVietnamProTextTheme(
              ThemeData.light().textTheme,
            ).copyWith(
              displayLarge: GoogleFonts.beVietnamPro(
                fontSize: 40,
                fontWeight: FontWeight.w900,
                color: LofiPalette.textCharcoal,
                letterSpacing: -1.5,
              ),
              headlineMedium: GoogleFonts.beVietnamPro(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: LofiPalette.textCharcoal,
              ),
              titleMedium: GoogleFonts.beVietnamPro(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: LofiPalette.textCharcoal,
              ),
              bodyMedium: GoogleFonts.beVietnamPro(
                fontSize: 14,
                color: LofiPalette.textSecondary,
              ),
              labelSmall: GoogleFonts.beVietnamPro(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: LofiPalette.textSecondary,
              ),
            ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ==========================================
// 2. MAIN HOME SCREEN
// ==========================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SearchBar(),
            CategoriesSection(),
            HeroBanner(),
            DealsSection(),
            OffersSection(),
            SuggestionsSection(),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}

// ==========================================
// 3. COMPONENTS
// ==========================================

// --- App Bar ---
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: LofiPalette.primaryCharcoal,
                  borderRadius: BorderRadius.circular(kBorderRadius),
                ),
                child: const Icon(
                  Icons.book,
                  color: LofiPalette.backgroundBeige,
                  size: 20,
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SÁCH',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: LofiPalette.primaryCharcoal,
                    ),
                  ),
                  Text(
                    'XƯA NAY',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: LofiPalette.accentOrange,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: LofiPalette.primaryCharcoal,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Text(
                  'Người mua',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: LofiPalette.backgroundBeige,
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  color: LofiPalette.backgroundBeige,
                  size: 16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 20);
}

// --- Search Bar ---
class SearchBar extends StatelessWidget {
  const SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color: LofiPalette.surfaceBeige,
          borderRadius: BorderRadius.circular(kBorderRadius + 8),
          boxShadow: const [
            BoxShadow(
              color: LofiPalette.primaryCharcoal,
              offset: Offset(4, 4),
              blurRadius: 0,
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Tìm kiếm sản phẩm, danh mục...',
            prefixIcon: const Icon(
              Icons.search,
              color: LofiPalette.primaryCharcoal,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(kBorderRadius + 8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }
}

// --- Categories Section ---
class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {'icon': Icons.book_online_outlined, 'name': 'Sách'},
      {'icon': Icons.palette_outlined, 'name': 'Văn phòng phẩm'},
      {'icon': Icons.eco_outlined, 'name': 'Trang trí'},
      {'icon': Icons.coffee_outlined, 'name': 'Đồ gốm'},
    ];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DANH MỤC'.toUpperCase(),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.72,
            children: categories.map((category) {
              return CategoryCard(
                icon: category['icon'],
                name: category['name'],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final IconData icon;
  final String name;

  const CategoryCard({super.key, required this.icon, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: LofiPalette.secondaryNavy,
        borderRadius: BorderRadius.circular(kBorderRadius),
        boxShadow: const [
          BoxShadow(
            color: LofiPalette.primaryCharcoal,
            offset: Offset(3, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: LofiPalette.surfaceBeige, size: 28),
          const SizedBox(height: 8),
          Text(
            name,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: LofiPalette.surfaceBeige,
              fontSize: 10,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

// --- Hero Banner ---
class HeroBanner extends StatelessWidget {
  const HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Stack(
        children: [
          Positioned(
            top: -10,
            left: 20,
            child: Text(
              'COZY READING',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: LofiPalette.primaryCharcoal.withOpacity(0.1),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: LofiPalette.primaryCharcoal,
              borderRadius: BorderRadius.circular(kBorderRadius + 8),
              boxShadow: const [
                BoxShadow(
                  color: LofiPalette.accentOrange,
                  offset: Offset(5, 5),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ƯU ĐÃI'.toUpperCase(),
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: LofiPalette.accentOrange,
                              fontSize: 14,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Khám phá thế giới tri thức',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: LofiPalette.backgroundBeige,
                              fontSize: 20,
                              height: 1.2,
                            ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: LofiPalette.accentOrange,
                          foregroundColor: LofiPalette.primaryCharcoal,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(kBorderRadius),
                          ),
                        ),
                        child: Text(
                          'Xem ngay',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                // Place a placeholder for the illustrative character
                Container(
                  width: 80,
                  height: 120,
                  color: LofiPalette.backgroundBeige.withOpacity(0.2),
                  child: const Center(
                    child: Text(
                      'Character\nPlaceholder',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: LofiPalette.backgroundBeige,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- Deals Section ---
class DealsSection extends StatelessWidget {
  const DealsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ƯU ĐÃI CHỚP NHOÁNG'.toUpperCase(),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildDealTag('Tất cả', isActive: true),
              const SizedBox(width: 8),
              _buildDealTag('Tiểu thuyết'),
              const SizedBox(width: 8),
              _buildDealTag('Tâm lý学'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDealTag(String label, {bool isActive = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? LofiPalette.secondaryNavy : LofiPalette.surfaceBeige,
        borderRadius: BorderRadius.circular(20),
        border: isActive
            ? Border.all(color: LofiPalette.primaryCharcoal)
            : Border.all(color: LofiPalette.surfaceBeige),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive
              ? LofiPalette.surfaceBeige
              : LofiPalette.primaryCharcoal,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// --- Offers Section ---
class OffersSection extends StatelessWidget {
  const OffersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(height: 10); // Spacing placeholder
  }
}

// --- Suggestions Section ---
class SuggestionsSection extends StatelessWidget {
  const SuggestionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'GỢI Ý CHO BẠN'.toUpperCase(),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Row(
                children: [
                  const Icon(
                    Icons.filter_list,
                    color: LofiPalette.accentOrange,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Lọc',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: LofiPalette.primaryCharcoal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.72,
            children: const [
              ProductCard(
                imageUrl: 'asset/image_1_book1.png',
                status: 'Mới 100%',
                title: 'milk and honey',
                subtitle: 'rupí kaur',
                price: '85.000',
              ),
              ProductCard(
                imageUrl: 'asset/image_1_book2.png',
                status: 'Như mới (99%)',
                title: 'HOW INNOVATION WORKS',
                subtitle: 'MATT RIDLEY',
                price: '150.000',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String status;
  final String title;
  final String subtitle;
  final String price;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.status,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: LofiPalette.surfaceBeige,
        borderRadius: BorderRadius.circular(kBorderRadius),
        boxShadow: const [
          BoxShadow(
            color: LofiPalette.primaryCharcoal,
            offset: Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(kBorderRadius),
                  topRight: Radius.circular(kBorderRadius),
                ),
                child: Image.asset(
                  imageUrl,
                  fit: BoxFit.cover,
                  height: 160,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 160,
                      width: double.infinity,
                      color: LofiPalette.backgroundBeige,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.menu_book_outlined,
                        color: LofiPalette.primaryCharcoal,
                        size: 36,
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: LofiPalette.tagBg,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    status,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: LofiPalette.textSecondary,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(fontSize: 14),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
                const SizedBox(height: 10),
                Text(
                  '$price đ',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 18,
                    color: LofiPalette.accentOrange,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- Bottom Navigation Bar ---
class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: LofiPalette.backgroundBeige,
        border: Border(
          top: BorderSide(color: LofiPalette.primaryCharcoal, width: 2),
        ),
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: LofiPalette.accentOrange,
        unselectedItemColor: LofiPalette.primaryCharcoal,
        currentIndex: 0,
        selectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.normal,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 24),
            label: 'Trang chủ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined, size: 24),
            label: 'Khám phá',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, size: 24),
            label: 'Cá nhân',
          ),
        ],
      ),
    );
  }
}
