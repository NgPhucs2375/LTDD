import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const DetailsApp());
}

class DetailsApp extends StatelessWidget {
  const DetailsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductDetailScreen(),
    );
  }
}

class EditorialColors {
  static const Color surface = Color(0xFFFFF8F0);
  static const Color surfaceContainerLow = Color(0xFFFAF3E9);
  static const Color surfaceContainerHighest = Color(0xFFE8E2D8);
  static const Color primary = Color(0xFF885120);
  static const Color primaryContainer = Color(0xFFD9955E);
  static const Color onPrimaryContainer = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF1E1B15);
  static const Color secondaryFixed = Color(0xFFE4E2E1);
  static const Color outlineVariant = Color(0xFFD7C3B6);
}

class EditorialStyles {
  static final BoxShadow ambientShadow = BoxShadow(
    color: EditorialColors.onSurface.withValues(alpha: 0.06),
    offset: const Offset(0, 10),
    blurRadius: 30,
  );

  static final Border ghostBorder = Border.all(
    color: EditorialColors.outlineVariant.withValues(alpha: 0.15),
    width: 1,
  );
}

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EditorialColors.surface,
      extendBodyBehindAppBar: true,
      appBar: const _GlassmorphismAppBar(),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(top: 80, bottom: 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _ProductGallery(),
                SizedBox(height: 16),
                _ProductHeader(),
                SizedBox(height: 40),
                _SectionWrap(title: 'Mo ta'),
                SizedBox(height: 40),
                _SectionWrap(title: 'Chi tiet san pham'),
                SizedBox(height: 40),
                _SectionWrap(title: 'Danh gia (1.2k)'),
                SizedBox(height: 40),
                _SectionWrap(title: 'Co the ban se thich'),
              ],
            ),
          ),
          const _StickyBottomActionBar(),
        ],
      ),
    );
  }
}

class _GlassmorphismAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const _GlassmorphismAppBar();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          color: EditorialColors.surface.withValues(alpha: 0.85),
          child: SafeArea(
            child: SizedBox(
              height: kToolbarHeight,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: EditorialColors.onSurface,
                    ),
                    onPressed: () => Navigator.maybePop(context),
                  ),
                  const Expanded(
                    child: Text(
                      'The Archivist',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                        color: EditorialColors.onSurface,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.share_outlined,
                      color: EditorialColors.primary,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _ProductGallery extends StatelessWidget {
  const _ProductGallery();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: 10,
          left: -10,
          child: Text(
            'CLASSIC',
            style: TextStyle(
              fontSize: 80,
              fontWeight: FontWeight.w900,
              color: EditorialColors.onSurface.withValues(alpha: 0.04),
              letterSpacing: -2,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [EditorialStyles.ambientShadow],
            ),
            child: Image.network(
              'https://images.unsplash.com/photo-1544947950-fa07a98d237f?auto=format&fit=crop&q=80&w=400&h=600',
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 220,
                  height: 300,
                  color: EditorialColors.surfaceContainerHighest,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.menu_book_outlined,
                    size: 44,
                    color: EditorialColors.outlineVariant,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ProductHeader extends StatelessWidget {
  const _ProductHeader();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dac Nhan Tam (Ban dac biet)',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: EditorialColors.onSurface,
              height: 1.2,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'boi Dale Carnegie',
            style: TextStyle(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: EditorialColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionWrap extends StatelessWidget {
  final String title;
  const _SectionWrap({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 1,
            color: EditorialColors.outlineVariant,
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: EditorialColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _StickyBottomActionBar extends StatelessWidget {
  const _StickyBottomActionBar();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: EditorialColors.surface.withValues(alpha: 0.9),
          border: Border(
            top: BorderSide(
              color: EditorialColors.outlineVariant.withValues(alpha: 0.2),
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Them vao gio'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: EditorialColors.primary,
                    foregroundColor: EditorialColors.onPrimaryContainer,
                  ),
                  child: const Text('Mua ngay'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
