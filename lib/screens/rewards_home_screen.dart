import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:optifii/widgets/promo_band_widget.dart';
import 'package:optifii/widgets/band_card_widget.dart';
import 'search_screen.dart';
import 'all_categories_screen.dart';
import 'order_history_screen.dart';
import 'vouchar_details_scree.dart';

class RewardsHomeScreenV1 extends StatelessWidget {
  const RewardsHomeScreenV1({super.key});

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF3B1F7A),
      Color(0xFF1A1040),
      Color(0xFF0D0B1E),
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
                      const PromoBanner(),
                      SizedBox(height: 24.h),
                      _buildSectionHeader('Trending Brands', context),
                      SizedBox(height: 12.h),
                      _buildTrendingBrands(context),
                      SizedBox(height: 24.h),
                      _buildOptifiiPromo(),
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
            style: GoogleFonts.outfit(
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
    return Builder(builder: (context) => GestureDetector(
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
                style: GoogleFonts.outfit(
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
    ));
  }

  Widget _buildCategoryChips() {
    const categories = ['Quick Commerce', 'Entertainment', 'Fashion', 'Electronics'];
    return SizedBox(
      height: 48.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        itemCount: categories.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (context, i) => Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
          ),
          child: Text(
            categories[i],
            style: GoogleFonts.outfit(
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
          Text(title, style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AllCategoriesScreen())),
            child: Row(children: [
              Text('Explore', style: GoogleFonts.outfit(fontSize: 13.sp, color: Colors.white.withValues(alpha: 0.6))),
              SizedBox(width: 2.w),
              Icon(Icons.chevron_right, color: Colors.white.withValues(alpha: 0.6), size: 18.sp),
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
      height: 150.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: brands.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (context, i) => GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => VoucherDetailScreen(brand: brands[i])),
          ),
          child: BrandCard(brand: brands[i]),
        ),
      ),
    );
  }

  Widget _buildOptifiiPromo() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        height: 160.h,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6B3FD4), Color(0xFF9B5CF5)],
          ),
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -20,
              top: -20,
              child: Container(
                width: 100.w,
                height: 100.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.07),
                ),
              ),
            ),
            Positioned(
              right: 20,
              bottom: -30,
              child: Container(
                width: 130.w,
                height: 130.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.06),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 30.w,
                        height: 30.h,
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: Center(
                          child: Text('O',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                  color: const Color(0xFF6B3FD4))),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'OptiFii',
                        style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text('Make Every Gift',
                      style: GoogleFonts.outfit(fontSize: 13.sp, color: Colors.white.withValues(alpha: 0.8))),
                  Text('Feel Special',
                      style: GoogleFonts.outfit(fontSize: 20.sp, fontWeight: FontWeight.w800, color: Colors.white)),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 7.h),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20.r)),
                    child: Text('Explore now',
                        style: GoogleFonts.outfit(
                            fontSize: 12.5.sp, fontWeight: FontWeight.w600, color: const Color(0xFF6B3FD4))),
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
      height: 150.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: brands.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (context, i) => GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => VoucherDetailScreen(brand: brands[i])),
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
        child: Center(child: Icon(Icons.location_on, color: Colors.white, size: 28.sp)),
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
              style: TextStyle(color: const Color(0xFF1A9ED0), fontSize: 26.sp, fontWeight: FontWeight.bold)),
        ),
      );
}

class _LifestyleLogo extends StatelessWidget {
  const _LifestyleLogo();
  @override
  Widget build(BuildContext context) => Center(
        child: Text('lifestyle',
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A1040),
                letterSpacing: -0.5)),
      );
}

class _AmazonLogo extends StatelessWidget {
  const _AmazonLogo();
  @override
  Widget build(BuildContext context) => Center(
        child: Text('amazon.',
            style: TextStyle(
                fontSize: 18.sp, fontWeight: FontWeight.w800, color: const Color(0xFF1A1040))),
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
              style: TextStyle(color: Colors.white, fontSize: 22.sp, fontWeight: FontWeight.bold)),
        ),
      );
}
