import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../product/models/product_model.dart';
import '../../product/screens/product_details_screen.dart';
import '../widgets/home_header.dart';
import '../widgets/search_filter_bar.dart';
import '../widgets/category_tabs.dart';
import '../widgets/product_card.dart';
import '../widgets/custom_bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product(
        title: 'Cheeseburger',
        subtitle: "Wendy's Burger",
        rating: '4.9',
        imagePath: 'assets/images/burger_1.png',
        price: '8.24',
        description: "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection.",
      ),
      Product(
        title: 'Hamburger',
        subtitle: "Veggie Burger",
        rating: '4.8',
        imagePath: 'assets/images/burger_2.png',
        price: '7.50',
        description: "A delicious veggie burger made with fresh vegetables and secret spices, topped with melted cheese and crispy lettuce.",
      ),
      Product(
        title: 'Hamburger',
        subtitle: "Chicken Burger",
        rating: '4.6',
        imagePath: 'assets/images/burger_3.png',
        price: '9.00',
        description: "Crispy fried chicken breast with spicy mayo and pickles, served on a toasted bun for the perfect crunch.",
      ),
      Product(
        title: 'Hamburger',
        subtitle: "Fried Chicken",
        rating: '4.5',
        imagePath: 'assets/images/burger_4.png',
        price: '8.50',
        description: "Traditional fried chicken burger with a special blend of herbs and spices that gives it an authentic flavor.",
      ),
      Product(
        title: 'Cheeseburger',
        subtitle: "Wendy's Burger",
        rating: '4.9',
        imagePath: 'assets/images/burger_1.png',
        price: '8.24',
        description: "Double patty cheeseburger with melted American cheese and fresh toppings, a Wendy's specialty.",
      ),
      Product(
        title: 'Hamburger',
        subtitle: "Veggie Burger",
        rating: '4.8',
        imagePath: 'assets/images/burger_2.png',
        price: '7.50',
        description: "Plant-based patty that tastes just like meat, perfect for those looking for a healthy yet tasty option.",
      ),
      Product(
        title: 'Hamburger',
        subtitle: "Chicken Burger",
        rating: '4.6',
        imagePath: 'assets/images/burger_3.png',
        price: '9.00',
        description: "Zesty chicken burger featuring grilled breast meat and a splash of lime for a refreshing kick.",
      ),
      Product(
        title: 'Hamburger',
        subtitle: "Fried Chicken",
        rating: '4.5',
        imagePath: 'assets/images/burger_4.png',
        price: '8.50',
        description: "The ultimate comfort food in a bun – crispy, golden fried chicken with creamy coleslaw.",
      ),
    ];



    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenPadding,
                  vertical: AppSpacing.elementSpacing
              ),
              child: const Column(
                children: [
                  HomeHeader(),
                  SizedBox(height: AppSpacing.sectionSpacing),
                  SearchFilterBar(),
                  SizedBox(height: 20),
                  CategoryTabs(),
                ],
              ),
            ),
          ),

          Expanded(
            child: GridView.builder(
              itemCount: products.length,
              padding: const EdgeInsets.only(
                  left: AppSpacing.screenPadding,
                  right: AppSpacing.screenPadding,
                  top: 10,
                  bottom: 100
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
              ),
              itemBuilder: (context, index) {
                final product = products[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailScreen(product: product),
                      ),
                    );
                  },
                  child: ProductCard(
                    title: product.title,
                    subtitle: product.subtitle,
                    rating: product.rating,
                    imagePath: product.imagePath,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}