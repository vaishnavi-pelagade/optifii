import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:optifii/screens/vouchar_details_scree.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _query = '';

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF3B1F7A), Color(0xFF1A1040), Color(0xFF0D0B1E)],
    stops: [0.0, 0.45, 1.0],
  );

  final _categories = ['Quick Commerce', 'Entertainment', 'Fashion', 'Electronics'];

  final _brands = [
    _SearchBrand('Lifestyle', '6% off', Colors.white, _LifestyleLogoSearch()),
    _SearchBrand('Amazon', '6% off', Colors.white, _AmazonLogoSearch()),
    _SearchBrand('Bigbasket', '6% off', const Color(0xFF84C441), _BigbasketLogoSearch()),
    _SearchBrand('MakeMyTrip', '6% off', const Color(0xFF1A9ED0), _MakemytripLogoSearch()),
    _SearchBrand('Swiggy', '6% off', const Color(0xFFFC8019), _SwiggyLogoSearch()),
    _SearchBrand('Flipkart', '6% off', const Color(0xFF2874F0), _FlipkartLogoSearch()),
    _SearchBrand('Zomato', '6% off', const Color(0xFFE23744), _ZomatoLogoSearch()),
    _SearchBrand('Myntra', '6% off', const Color(0xFFFF3F6C), _MyntraLogoSearch()),
  ];

  List<_SearchBrand> get _filteredBrands => _query.isEmpty
      ? _brands
      : _brands.where((b) => b.name.toLowerCase().contains(_query.toLowerCase())).toList();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: _bgGradient),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearchBar(context),
              _buildCategoryChips(),
              SizedBox(height: 8.h),
              Expanded(child: _buildBody(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 10.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 34.w,
              height: 34.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 14.sp),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Container(
              height: 42.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(22.r),
                border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
              ),
              child: TextField(
                controller: _controller,
                autofocus: true,
                style: GoogleFonts.outfit(color: Colors.white, fontSize: 14.sp),
                decoration: InputDecoration(
                  hintText: _query.isEmpty ? 'Search Brands' : null,
                  hintStyle: GoogleFonts.outfit(color: Colors.white.withValues(alpha: 0.40), fontSize: 14.sp),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
                  border: InputBorder.none,
                  isDense: true,
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Icon(Icons.search, color: Colors.white.withValues(alpha: 0.70), size: 22.sp),
        ],
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 36.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (_, i) => Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
          ),
          child: Text(
            _categories[i],
            style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.80), fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_query.isEmpty) return _buildEmptyState();
    if (_query.isNotEmpty && _filteredBrands.isEmpty) return _buildNoResults();
    return _buildResults(context);
  }

  Widget _buildEmptyState() {
    return Center(
      child: Text('No Search History',
          style: GoogleFonts.outfit(fontSize: 15.sp, color: Colors.white.withValues(alpha: 0.35))),
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Text('No results found',
          style: GoogleFonts.outfit(fontSize: 15.sp, color: Colors.white.withValues(alpha: 0.35))),
    );
  }

  Widget _buildResults(BuildContext context) {
    if (_query.length < 3) return _buildSuggestionList(context);
    return _buildGridResults(context);
  }

  Widget _buildSuggestionList(BuildContext context) {
    final matchedBrands = _filteredBrands;
    final categories = _categories.where((c) => c.toLowerCase().contains(_query.toLowerCase())).toList();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h),
          if (matchedBrands.isNotEmpty) ...[
            Text('Brands',
                style: GoogleFonts.outfit(fontSize: 13.sp, color: Colors.white.withValues(alpha: 0.45), fontWeight: FontWeight.w600)),
            SizedBox(height: 10.h),
            ...matchedBrands.take(3).map((b) => _SuggestionTile(
              leading: b.logo,
              bgColor: b.bgColor,
              label: b.name,
              onTap: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => VoucherDetailScreen(brand: _BrandAdapter(b)),
              )),
            )),
            SizedBox(height: 16.h),
          ],
          if (categories.isNotEmpty) ...[
            Text('Categories',
                style: GoogleFonts.outfit(fontSize: 13.sp, color: Colors.white.withValues(alpha: 0.45), fontWeight: FontWeight.w600)),
            SizedBox(height: 10.h),
            ...categories.map((c) => _SuggestionTile(
              leading: Icon(Icons.category_outlined, color: Colors.white54, size: 20.sp),
              bgColor: Colors.white.withValues(alpha: 0.12),
              label: c,
              onTap: () {},
            )),
          ],
        ],
      ),
    );
  }

  Widget _buildGridResults(BuildContext context) {
    final results = _filteredBrands;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 12.h),
          child: Text(
            'Showing related results for "$_query"',
            style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.50)),
          ),
        ),
        Expanded(
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.15,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
            ),
            itemCount: results.length,
            itemBuilder: (context, i) {
              final b = results[i];
              return GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => VoucherDetailScreen(brand: _BrandAdapter(b)),
                )),
                child: Container(
                  decoration: BoxDecoration(
                    color: b.bgColor == Colors.white ? Colors.white : b.bgColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: b.bgColor == Colors.white ? Colors.transparent : b.bgColor.withValues(alpha: 0.25),
                    ),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 8, offset: const Offset(0, 3))],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 56.w, height: 56.h, child: b.logo),
                      SizedBox(height: 10.h),
                      Text(b.name,
                          style: GoogleFonts.outfit(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: b.bgColor == Colors.white ? const Color(0xFF1A1040) : Colors.white)),
                      SizedBox(height: 2.h),
                      Text(b.discount,
                          style: GoogleFonts.outfit(
                              fontSize: 11.5.sp, color: const Color(0xFF5FC88F), fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ── Suggestion tile ───────────────────────────────────────────────────────
class _SuggestionTile extends StatelessWidget {
  final Widget leading;
  final Color bgColor;
  final String label;
  final VoidCallback onTap;
  const _SuggestionTile({required this.leading, required this.bgColor, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        ),
        child: Row(
          children: [
            Container(
              width: 36.w,
              height: 36.h,
              decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(8.r)),
              child: Center(child: SizedBox(width: 24.w, height: 24.h, child: leading)),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Text(label,
                  style: GoogleFonts.outfit(fontSize: 14.sp, fontWeight: FontWeight.w500, color: Colors.white)),
            ),
            Icon(Icons.chevron_right, color: Colors.white.withValues(alpha: 0.35), size: 18.sp),
          ],
        ),
      ),
    );
  }
}

// ── Brand model ───────────────────────────────────────────────────────────
class _SearchBrand {
  final String name;
  final String discount;
  final Color bgColor;
  final Widget logo;
  const _SearchBrand(this.name, this.discount, this.bgColor, this.logo);
}

class _BrandAdapter {
  final _SearchBrand b;
  const _BrandAdapter(this.b);
  String get name => b.name;
  String get discount => b.discount;
  Color get bgColor => b.bgColor;
  Widget get logo => b.logo;
}

// ── Logo widgets ──────────────────────────────────────────────────────────
class _LifestyleLogoSearch extends StatelessWidget {
  const _LifestyleLogoSearch();
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(6.r),
        child: Image.asset('assets/images/lifestyle.png', fit: BoxFit.contain),
      );
}

class _AmazonLogoSearch extends StatelessWidget {
  const _AmazonLogoSearch();
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(6.r),
        child: Image.asset('assets/images/amazon.png', fit: BoxFit.contain),
      );
}

class _BigbasketLogoSearch extends StatelessWidget {
  const _BigbasketLogoSearch();
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(color: const Color(0xFF84C441), borderRadius: BorderRadius.circular(8.r)),
        child: Center(child: Text('bb', style: TextStyle(color: Colors.white, fontSize: 18.sp, fontWeight: FontWeight.bold))),
      );
}

class _MakemytripLogoSearch extends StatelessWidget {
  const _MakemytripLogoSearch();
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8.r)),
        child: Center(child: Text('mmt', style: TextStyle(color: const Color(0xFF1A9ED0), fontSize: 12.sp, fontWeight: FontWeight.bold))),
      );
}

class _SwiggyLogoSearch extends StatelessWidget {
  const _SwiggyLogoSearch();
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(color: const Color(0xFFFC8019), borderRadius: BorderRadius.circular(8.r)),
        child: Center(child: Icon(Icons.location_on, color: Colors.white, size: 22.sp)),
      );
}

class _FlipkartLogoSearch extends StatelessWidget {
  const _FlipkartLogoSearch();
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(color: const Color(0xFF2874F0), borderRadius: BorderRadius.circular(8.r)),
        child: Center(child: Text('f', style: TextStyle(color: Colors.white, fontSize: 24.sp, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic))),
      );
}

class _ZomatoLogoSearch extends StatelessWidget {
  const _ZomatoLogoSearch();
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(color: const Color(0xFFE23744), borderRadius: BorderRadius.circular(8.r)),
        child: Center(child: Text('Z', style: TextStyle(color: Colors.white, fontSize: 22.sp, fontWeight: FontWeight.bold))),
      );
}

class _MyntraLogoSearch extends StatelessWidget {
  const _MyntraLogoSearch();
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(color: const Color(0xFFFF3F6C), borderRadius: BorderRadius.circular(8.r)),
        child: Center(child: Text('M', style: TextStyle(color: Colors.white, fontSize: 22.sp, fontWeight: FontWeight.bold))),
      );
}
