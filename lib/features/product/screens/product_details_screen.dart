import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_style.dart';
import '../models/product_model.dart';
import '../widgets/product_image_slider.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 2; // ছবির মতো ডিফল্ট ২
  double spicyValue = 0.5;

  @override
  Widget build(BuildContext context) {

    final List<String> imageList = [
      'assets/images/burger_splash.png',
      'assets/images/burger_splash.png',
      'assets/images/burger_splash.png',
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // টপ বার (Back & Search)
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.elementSpacing, // ওপর-নিচে গ্যাপ ঠিক রাখুন
                  horizontal: 5, // ডানে-বামে প্যাডিং কমিয়ে দিন যাতে আইকন কিনারায় চলে আসে
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Icon(Icons.search, size: 28, color: AppColors.textPrimary),
                  ],
                ),
              ),
              ProductImageSlider(
                images: imageList,
                heroTag: widget.product.title,
              ),
              // মেইন প্রোডাক্ট ইমেজ
              // Center(
              //   child: Hero(
              //     tag: widget.product.title,
              //     child: Image.asset(
              //       'assets/images/burger_splash.png',
              //       height: 250,
              //       fit: BoxFit.contain,
              //     ),
              //   ),
              // ),


              const SizedBox(height: AppSpacing.sectionSpacing),

              // টাইটেল, রেটিং এবং ডেসক্রিপশন
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product.title,
                      style: AppTextStyle.productTitle.copyWith(fontSize: 24),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star, color: AppColors.ratingStar, size: 20),
                        Text(
                          " ${widget.product.rating} - 26 mins",
                          style: AppTextStyle.h1.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.elementSpacing),
                    Text(
                      widget.product.description,
                      style: AppTextStyle.h1.copyWith(
                        fontSize: 14,
                        height: 1.5,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.sectionSpacing),

              // Spicy এবং Portion সেকশন
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Spicy Slider
                    _buildSpicySection(),

                    // Portion Counter
                    _buildPortionSection(),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomActionBar(),
    );
  }

  // Spicy Slider উইজেট
  Widget _buildSpicySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Spicy", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        SizedBox(
          width: 150,
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.greyLight,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withOpacity(0.2),
            ),
            child: Slider(
              value: spicyValue,
              onChanged: (value) => setState(() => spicyValue = value),
            ),
          ),
        ),
        const SizedBox(width: 150, child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Mild", style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
            Text("Hot", style: TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        )),
      ],
    );
  }

  // Portion/Quantity উইজেট
  Widget _buildPortionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Portion", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Row(
          children: [
            _counterButton(Icons.remove, () => setState(() => quantity > 1 ? quantity-- : null)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text("$quantity", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            _counterButton(Icons.add, () => setState(() => quantity++)),
          ],
        ),
      ],
    );
  }

  Widget _counterButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.white, size: 20),
      ),
    );
  }

  // প্রাইস এবং অর্ডার বাটন
  Widget _buildBottomActionBar() {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      child: Row(
        children: [
          // Price Container
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppSpacing.radiusM),
            ),
            alignment: Alignment.center,
            child: Text(
              "\$${widget.product.price}",
              style: const TextStyle(color: AppColors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 15),
          // Order Now Button
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3C2F2F), // ছবির গাঢ় রঙ
                // height: 60-এর পরিবর্তে নিচের লাইনটি ব্যবহার করুন
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusM)
                ),
              ),
              child: const Text(
                  "ORDER NOW",
                  style: TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold
                  )
              ),
            ),
          ),
        ],
      ),
    );
  }
}