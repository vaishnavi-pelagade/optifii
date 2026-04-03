import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'buy_now_screen.dart';

class SendGiftScreen extends StatefulWidget {
  const SendGiftScreen({super.key});

  @override
  State<SendGiftScreen> createState() => _SendGiftScreenState();
}

class _SendGiftScreenState extends State<SendGiftScreen> {
  int _selectedTheme = 0;
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _messageController = TextEditingController();

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF2D1A6B), Color(0xFF1A1040), Color(0xFF0D0B1E)],
    stops: [0.0, 0.4, 1.0],
  );

  final _themes = [
    {'label': 'Happy Birthday', 'color1': Color(0xFF4FC3F7), 'color2': Color(0xFF7986CB), 'image': 'assets/images/happybirthday.png'},
    {'label': 'Thank You', 'color1': Color(0xFF1A1A2E), 'color2': Color(0xFF16213E), 'image': 'assets/images/thankyou.png'},
    {'label': 'Thank You', 'color1': Color(0xFFE91E63), 'color2': Color(0xFFAD1457), 'image': 'assets/images/thankyou.png'},
    {'label': 'Thank You', 'color1': Color(0xFFFDD835), 'color2': Color(0xFFF9A825), 'image': 'assets/images/thankyou.png'},
    {'label': 'Happy Birthday', 'color1': Color(0xFF4CAF50), 'color2': Color(0xFF2E7D32), 'image': 'assets/images/happybd.png'},
    {'label': 'Gift Voucher', 'color1': Color(0xFF9C27B0), 'color2': Color(0xFF6A1B9A), 'image': 'assets/images/giftvoucher.png'},
    {'label': 'Voucher', 'color1': Color(0xFF3F51B5), 'color2': Color(0xFF283593), 'image': 'assets/images/giftvoucher.png'},
    {'label': '50% off', 'color1': Color(0xFFFF5722), 'color2': Color(0xFFBF360C), 'image': 'assets/images/fiftypercentoff.png'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: _bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 4.h),
                      _buildVoucherHeader(),
                      SizedBox(height: 14.h),
                      _buildBrandCard(),
                      SizedBox(height: 24.h),
                      _buildSectionLabel("Receiver's details"),
                      SizedBox(height: 12.h),
                      _buildTextField('Enter Receivers Name', _nameController),
                      SizedBox(height: 10.h),
                      _buildTextField('Enter Receivers Email', _emailController),
                      SizedBox(height: 10.h),
                      _buildTextField('Enter Receivers Mobile', _mobileController,
                          keyboardType: TextInputType.phone),
                      SizedBox(height: 10.h),
                      _buildTextField('Enter Message for Receiver', _messageController, maxLines: 3),
                      SizedBox(height: 6.h),
                      Text('200 Character',
                          style: GoogleFonts.outfit(fontSize: 11.sp, color: Colors.white.withValues(alpha: 0.35))),
                      SizedBox(height: 22.h),
                      _buildSectionLabel('Choose Theme'),
                      SizedBox(height: 12.h),
                      _buildThemeGrid(),
                      SizedBox(height: 14.h),
                      _buildViewPreviewButton(),
                      SizedBox(height: 22.h),
                      _buildSectionLabel('Preview your Gift Card'),
                      SizedBox(height: 12.h),
                      _buildGiftCardPreview(),
                      SizedBox(height: 100.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: _buildProceedButton(context),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36.w,
              height: 36.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 15.sp),
            ),
          ),
          SizedBox(width: 16.w),
          Text('Send a Gift',
              style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildVoucherHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Flipkart Voucher',
              style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          SizedBox(height: 3.h),
          Text('Validity: 6 months',
              style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.5))),
        ]),
        Row(children: [
          Text('Rs. 1000 ',
              style: GoogleFonts.outfit(
                  fontSize: 13.sp,
                  color: Colors.white.withValues(alpha: 0.45),
                  decoration: TextDecoration.lineThrough,
                  decorationColor: Colors.white.withValues(alpha: 0.45))),
          Text('Rs. 950',
              style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
        ]),
      ],
    );
  }

  Widget _buildBrandCard() {
    return Container(
      height: 130.h,
      decoration: BoxDecoration(color: const Color(0xFF3B63E8), borderRadius: BorderRadius.circular(16.r)),
      child: Center(
        child: Container(
          width: 68.w,
          height: 68.h,
          decoration: BoxDecoration(
            color: const Color(0xFFFFCC00),
            borderRadius: BorderRadius.circular(14.r),
            boxShadow: [BoxShadow(color: const Color(0xFFFFCC00).withValues(alpha: 0.3), blurRadius: 18)],
          ),
          child: Center(
            child: Text('f',
                style: TextStyle(
                    color: const Color(0xFF2874F0),
                    fontSize: 38.sp,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic)),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(text,
        style: GoogleFonts.outfit(fontSize: 15.sp, fontWeight: FontWeight.w600, color: Colors.white));
  }

  Widget _buildTextField(String hint, TextEditingController controller,
      {TextInputType? keyboardType, int maxLines = 1}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        style: GoogleFonts.outfit(color: Colors.white.withValues(alpha: 0.85), fontSize: 14.sp),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.outfit(color: Colors.white.withValues(alpha: 0.35), fontSize: 14.sp),
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildThemeGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1.3,
        crossAxisSpacing: 8.w,
        mainAxisSpacing: 8.h,
      ),
      itemCount: _themes.length,
      itemBuilder: (context, i) {
        final isSelected = _selectedTheme == i;
        final t = _themes[i];
        return GestureDetector(
          onTap: () => setState(() => _selectedTheme = i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: isSelected ? Colors.white : Colors.transparent, width: 2),
              image: DecorationImage(
                image: AssetImage(t['image'] as String),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    (t['color1'] as Color).withValues(alpha: 0.45),
                    (t['color2'] as Color).withValues(alpha: 0.65),
                  ],
                ),
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(6.r),
                  child: Text(t['label'] as String,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          shadows: const [Shadow(blurRadius: 4, color: Colors.black54)])),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildViewPreviewButton() {
    return Container(
      width: double.infinity,
      height: 48.h,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.20)),
      ),
      child: Center(
        child: Text('View Preview',
            style: GoogleFonts.outfit(fontSize: 15.sp, fontWeight: FontWeight.w600, color: Colors.white)),
      ),
    );
  }

  Widget _buildGiftCardPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14.r),
          child: Image.asset(
            _themes[_selectedTheme]['image'] as String,
            height: 160.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 16.h),
        Text('Hi Receiver,',
            style: GoogleFonts.outfit(fontSize: 15.sp, fontWeight: FontWeight.w700, color: Colors.white)),
        SizedBox(height: 4.h),
        Text("You've got a Flipkart Voucher",
            style: GoogleFonts.outfit(fontSize: 13.sp, color: Colors.white.withValues(alpha: 0.7))),
        SizedBox(height: 8.h),
        Text(
          'Your message will appear here – Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla facilisi. Vivamus lacinia odio vitae vestibulum vestibulum.',
          style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.5), height: 1.5),
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.all(14.r),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1640),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Row(children: [
            Container(
              width: 52.w,
              height: 52.h,
              decoration: BoxDecoration(color: const Color(0xFF3B63E8), borderRadius: BorderRadius.circular(10.r)),
              child: Center(
                child: Text('f',
                    style: TextStyle(
                        color: const Color(0xFFFFCC00),
                        fontSize: 28.sp,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic)),
              ),
            ),
            SizedBox(width: 14.w),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Rs. 5000',
                  style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
              SizedBox(height: 4.h),
              Text('Card Number:',
                  style: GoogleFonts.outfit(fontSize: 11.sp, color: Colors.white.withValues(alpha: 0.45))),
              Text('XXXX XXXX XXXX XXXX',
                  style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.7))),
              Text('PIN',
                  style: GoogleFonts.outfit(fontSize: 11.sp, color: Colors.white.withValues(alpha: 0.45))),
              Text('XXXXX',
                  style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.7))),
            ]),
          ]),
        ),
      ],
    );
  }

  Widget _buildProceedButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 28.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0B1E),
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.08))),
      ),
      child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BuyNowScreen())),
        child: Container(
          width: double.infinity,
          height: 54.h,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30.r)),
          child: Center(
            child: Text('Proceed',
                style: GoogleFonts.outfit(
                    fontSize: 16.sp, fontWeight: FontWeight.w700, color: const Color(0xFF1A1040))),
          ),
        ),
      ),
    );
  }
}
