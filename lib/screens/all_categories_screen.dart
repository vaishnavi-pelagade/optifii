import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AllCategoriesScreen extends StatefulWidget {
  const AllCategoriesScreen({super.key});

  @override
  State<AllCategoriesScreen> createState() => _AllCategoriesScreenState();
}

class _AllCategoriesScreenState extends State<AllCategoriesScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF3B1F7A), Color(0xFF1A1040), Color(0xFF0D0B1E)],
    stops: [0.0, 0.45, 1.0],
  );

  final _allCategories = [
    'Lifestyle', 'Lifestyle', 'Lifestyle', 'Lifestyle',
    'Lifestyle', 'Lifestyle', 'Lifestyle', 'Lifestyle',
    'Quick Commerce', 'Entertainment', 'Fashion', 'Electronics',
    'Travel', 'Food & Dining', 'Beauty', 'Sports',
  ];

  List<String> get _filtered => _query.isEmpty
      ? _allCategories
      : _allCategories.where((c) => c.toLowerCase().contains(_query.toLowerCase())).toList();

  @override
  void dispose() {
    _searchController.dispose();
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
              _buildTopBar(context),
              _buildSearchBar(),
              SizedBox(height: 8.h),
              Expanded(child: _buildList()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(children: [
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
        SizedBox(width: 16.w),
        Text(
          'All Categories',
          style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white),
        ),
      ]),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        height: 42.h,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
        ),
        child: Row(children: [
          SizedBox(width: 14.w),
          Icon(Icons.arrow_back_ios_new, color: Colors.white.withValues(alpha: 0.40), size: 13.sp),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: GoogleFonts.outfit(color: Colors.white, fontSize: 14.sp),
              decoration: InputDecoration(
                hintText: 'Search Category',
                hintStyle: GoogleFonts.outfit(color: Colors.white.withValues(alpha: 0.38), fontSize: 14.sp),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 10.h),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Icon(Icons.search, color: Colors.white.withValues(alpha: 0.50), size: 20.sp),
          SizedBox(width: 12.w),
        ]),
      ),
    );
  }

  Widget _buildList() {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      itemCount: _filtered.length,
      separatorBuilder: (_, __) => Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
      itemBuilder: (context, i) => _CategoryListTile(label: _filtered[i]),
    );
  }
}

class _CategoryListTile extends StatelessWidget {
  final String label;
  const _CategoryListTile({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.outfit(fontSize: 15.sp, fontWeight: FontWeight.w500, color: Colors.white),
          ),
          Icon(Icons.chevron_right, color: Colors.white.withValues(alpha: 0.35), size: 20.sp),
        ],
      ),
    );
  }
}
