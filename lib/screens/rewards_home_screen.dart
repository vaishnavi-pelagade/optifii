import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:optifii/widgets/promo_band_widget.dart';
import 'package:optifii/widgets/band_card_widget.dart';
import 'search_screen.dart';
import 'all_categories_screen.dart';
import 'order_history_screen.dart';
import 'vouchar_details_scree.dart';

class RewardsHomeScreen extends StatelessWidget {
  const RewardsHomeScreen({super.key});

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF3B1F7A), // deep violet top
      Color(0xFF1A1040), // dark indigo middle
      Color(0xFF0D0B1E), // near-black bottom
    ],
    stops: [0.0, 0.45, 1.0],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: _bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              _buildSearchBar(),
              _buildCategoryChips(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      const PromoBanner(),
                      const SizedBox(height: 24),
                      _buildSectionHeader('Trending Brands', context),
                      const SizedBox(height: 12),
                      _buildTrendingBrands(context),
                      const SizedBox(height: 24),
                      _buildOptifiiPromo(),
                      const SizedBox(height: 24),
                      _buildSectionHeader('Popular Brands', context),
                      const SizedBox(height: 12),
                      _buildPopularBrands(context),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Rewards',
            style: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderHistoryScreen())),
            child: Icon(Icons.menu, color: Colors.white.withOpacity(0.9), size: 26),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Builder(builder: (context) => GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
      child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.10),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            Text(
              'Search Brands/ Categories',
              style: GoogleFonts.outfit(
                fontSize: 13.5,
                color: Colors.white.withOpacity(0.45),
              ),
            ),
            const Spacer(),
            Icon(Icons.search, color: Colors.white.withOpacity(0.5), size: 20),
            const SizedBox(width: 14),
          ],
        ),
      ),
    )));
  }

  Widget _buildCategoryChips() {
    const categories = ['Quick Commerce', 'Entertainment', 'Fashion', 'Electronics'];
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.10)),
          ),
          child: Text(
            categories[i],
            style: GoogleFonts.outfit(
              fontSize: 12.5,
              color: Colors.white.withOpacity(0.85),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AllCategoriesScreen())),
            child: Row(children: [
              Text('Explore', style: GoogleFonts.outfit(fontSize: 13, color: Colors.white.withOpacity(0.6))),
              const SizedBox(width: 2),
              Icon(Icons.chevron_right, color: Colors.white.withOpacity(0.6), size: 18),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingBrands(BuildContext context) {
    final brands = [
      _BrandData('Flipkart', '6% off', const Color(0xFF2874F0), _FlipkartLogo()),
      _BrandData('Swiggy', '6% off', const Color(0xFFFC8019), _SwiggyLogo()),
      _BrandData('MakeMyTrip', '6% off', const Color(0xFF1A9ED0), _MakemytripLogo()),
    ];

    return SizedBox(
      height: 150,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: brands.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) => GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VoucherDetailScreen(brand: brands[i]),
            ),
          ),
          child: BrandCard(brand: brands[i]),
        ),
      ),
    );
  }

  Widget _buildOptifiiPromo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6B3FD4), Color(0xFF9B5CF5)],
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Stack(
          children: [
            // Decorative circles
            Positioned(
              right: -20,
              top: -20,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.07),
                ),
              ),
            ),
            Positioned(
              right: 20,
              bottom: -30,
              child: Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.06),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text('O',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Color(0xFF6B3FD4))),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'OptiFii',
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Make Every Gift',
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                  Text(
                    'Feel Special',
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Explore now',
                      style: GoogleFonts.outfit(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF6B3FD4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularBrands(BuildContext context) {
    final brands = [
      _BrandData('Lifestyle', '6% off', Colors.white, _LifestyleLogo()),
      _BrandData('Amazon', '6% off', Colors.white, _AmazonLogo()),
      _BrandData('BigBasket', '6% off', const Color(0xFF84C441), _BigbasketLogo()),
    ];

    return SizedBox(
      height: 150,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: brands.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) => GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VoucherDetailScreen(brand: brands[i]),
            ),
          ),
          child: BrandCard(brand: brands[i], isLight: true),
        ),
      ),
    );
  }
}

// ── Brand Data Model ────────────────────────────────────────────────────
class _BrandData {
  final String name;
  final String discount;
  final Color bgColor;
  final Widget logo;
  const _BrandData(this.name, this.discount, this.bgColor, this.logo);
}

// ignore: library_private_types_in_public_api
class BrandDataModel {
  final String name;
  final String discount;
  final Color bgColor;
  final Widget logo;
  const BrandDataModel(this.name, this.discount, this.bgColor, this.logo);
}

// ── Logo Widgets ─────────────────────────────────────────────────────────
class _FlipkartLogo extends StatelessWidget {
  const _FlipkartLogo();
  @override
  Widget build(BuildContext context) => Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFF2874F0),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Text('f',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic)),
        ),
      );
}

class _SwiggyLogo extends StatelessWidget {
  const _SwiggyLogo();
  @override
  Widget build(BuildContext context) => Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFFFC8019),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Icon(Icons.location_on, color: Colors.white, size: 28),
        ),
      );
}

class _MakemytripLogo extends StatelessWidget {
  const _MakemytripLogo();
  @override
  Widget build(BuildContext context) => Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Text('M',
              style: TextStyle(
                  color: Color(0xFF1A9ED0),
                  fontSize: 26,
                  fontWeight: FontWeight.bold)),
        ),
      );
}

class _LifestyleLogo extends StatelessWidget {
  const _LifestyleLogo();
  @override
  Widget build(BuildContext context) => const Center(
        child: Text('lifestyle',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1040),
                letterSpacing: -0.5)),
      );
}

class _AmazonLogo extends StatelessWidget {
  const _AmazonLogo();
  @override
  Widget build(BuildContext context) => const Center(
        child: Text('amazon.',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1040))),
      );
}

class _BigbasketLogo extends StatelessWidget {
  const _BigbasketLogo();
  @override
  Widget build(BuildContext context) => Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFF84C441),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Text('bb',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
        ),
      );
}

// Export the model for use in other files
typedef BrandCardData = _BrandData;