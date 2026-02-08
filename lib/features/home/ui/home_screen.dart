import 'package:flutter/material.dart';

import '../../Category/logic/category_type.dart';
import 'weidgets/categories_header.dart';
import 'weidgets/category_products_list_view.dart';
import 'weidgets/custom_serach_bar.dart';
import 'weidgets/furniture_promo_image.dart';
import 'weidgets/home_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header with Logo
              const HomeHeader(),
              CustomSearchBar(),
              SizedBox(height: 20),
              CategoriesHeader(
                title: 'Most-Recent',
                categoryType: CategoryType.mostRecent,
              ),
              FurniturePromoImage(imagePath: 'assets/images/collection.png'),
              SizedBox(height: 20),
              CategoriesHeader(
                title: 'Trending',
                categoryType: CategoryType.trending,
              ),
              const SizedBox(height: 10),
              CategoryProductsListView(
                fetchDataFunction: (cubit) => cubit.gettrending(),
              ),
              CategoriesHeader(
                title: 'Best Seller',
                categoryType: CategoryType.bestSellers,
              ),
              CategoryProductsListView(
                fetchDataFunction: (cubit) => cubit.getbestsellers(),
              ),
              CategoriesHeader(
                title: 'New Arrivals',
                categoryType: CategoryType.newArrivals,
              ),
              CategoryProductsListView(
                fetchDataFunction: (cubit) => cubit.getnewarrivals(),
              ),
              CategoriesHeader(
                title: 'Top Rated',
                categoryType: CategoryType.topRated,
              ),
              CategoryProductsListView(
                fetchDataFunction: (cubit) => cubit.gettoprated(),
              ),

              SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}
