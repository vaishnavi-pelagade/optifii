import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/band_card_widget.dart';
import '../widgets/promo_band_widget.dart';
import 'vouchar_details_scree.dart';
import 'search_screen.dart';
import 'order_history_screen.dart';
import 'all_categories_screen.dart';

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
                      SizedBox(height: 12.h),
                      Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Image.asset(
                          'assets/images/aeroplane.png',
                          width: double.infinity,
                          height: 200.h,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (index) {
                          final isActive = index == 0;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(horizontal: 4.w),
                            width: isActive ? 20.w : 8.w,
                            height: 8.h,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? Colors.white
                                  : Colors.white.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                          );
                        }),
                      ),
                      SizedBox(height: 12.h),
                      _buildSectionHeader('Trending Brands', context),
                      SizedBox(height: 12.h),
                      _buildTrendingBrands(context),
                      SizedBox(height: 16.h),
                      Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Image.asset(
                          'assets/images/optifii.png',
                          width: double.infinity,
                          height: 200.h,
                          fit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      _buildSectionHeader('Popular Brands', context),
                      SizedBox(height: 12.h),
                      _buildPopularBrands(context),
                      SizedBox(height: 32.h),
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
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Rewards',
            style: GoogleFonts.inter(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderHistoryScreen())),
            child: Icon(Icons.menu, color: Colors.white.withValues(alpha: 0.9), size: 26.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Container(
            height: 46.h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: Row(
              children: [
                SizedBox(width: 14.w),
                Text(
                  'Search Brands/ Categories',
                  style: GoogleFonts.inter(
                    fontSize: 13.5.sp,
                    color: Colors.white.withValues(alpha: 0.45),
                  ),
                ),
                const Spacer(),
                Icon(Icons.search, color: Colors.white.withValues(alpha: 0.5), size: 20.sp),
                SizedBox(width: 14.w),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    const categories = ['Quick Commerce', 'Entertainment', 'Fashion', 'Electronics'];
    return SizedBox(
      height: 55.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        itemCount: categories.length,
        separatorBuilder: (_, _) => SizedBox(width: 8.w),
        itemBuilder: (context, i) => Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
          ),
          child: Text(
            categories[i],
            style: GoogleFonts.inter(
              fontSize: 12.5.sp,
              color: Colors.white.withValues(alpha: 0.85),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AllCategoriesScreen())),
            child: Row(
              children: [
                Text(
                  'Explore',
                  style: GoogleFonts.inter(
                    fontSize: 13.sp,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                SizedBox(width: 2.w),
                Icon(Icons.chevron_right, color: Colors.white.withValues(alpha: 0.6), size: 18.sp),
              ],
            ),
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
      height: 170.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: brands.length,
        separatorBuilder: (_, _) => SizedBox(width: 12.w),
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

  Widget _buildPopularBrands(BuildContext context) {
    final brands = [
      _BrandData('Lifestyle', '6% off', Colors.white, _LifestyleLogo()),
      _BrandData('Amazon', '6% off', Colors.white, _AmazonLogo()),
      _BrandData('BigBasket', '6% off', const Color(0xFF84C441), _BigbasketLogo()),
    ];

    return SizedBox(
      height: 180.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: brands.length,
        separatorBuilder: (_, _) => SizedBox(width: 12.w),
        itemBuilder: (context, i) => GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VoucherDetailScreen(brand: brands[i]),
            ),
          ),
          child: BrandCard(brand: brands[i], isLight: false),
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
        width: 52.w,
        height: 52.h,
        decoration: BoxDecoration(
          color: const Color(0xFF2874F0),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Center(
          child: Text('f',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic)),
        ),
      );
}

class _SwiggyLogo extends StatelessWidget {
  const _SwiggyLogo();
  @override
  Widget build(BuildContext context) => Container(
        width: 52.w,
        height: 52.h,
        decoration: BoxDecoration(
          color: const Color(0xFFFC8019),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Center(
          child: Icon(Icons.location_on, color: Colors.white, size: 28.sp),
        ),
      );
}

class _MakemytripLogo extends StatelessWidget {
  const _MakemytripLogo();
  @override
  Widget build(BuildContext context) => Container(
        width: 52.w,
        height: 52.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Center(
          child: Text('M',
              style: TextStyle(
                  color: const Color(0xFF1A9ED0),
                  fontSize: 26.sp,
                  fontWeight: FontWeight.bold)),
        ),
      );
}

class _LifestyleLogo extends StatelessWidget {
  const _LifestyleLogo();
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: Image.asset('assets/images/lifestyle.png', fit: BoxFit.contain),
      );
}

class _AmazonLogo extends StatelessWidget {
  const _AmazonLogo();
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: Image.asset('assets/images/amazon.png', fit: BoxFit.contain),
      );
}

class _BigbasketLogo extends StatelessWidget {
  const _BigbasketLogo();
  @override
  Widget build(BuildContext context) => Container(
        width: 52.w,
        height: 52.h,
        decoration: BoxDecoration(
          color: const Color(0xFF84C441),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Center(
          child: Text('bb',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold)),
        ),
      );
}

// Export the model for use in other files
typedef BrandCardData = _BrandData;
