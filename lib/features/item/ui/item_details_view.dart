import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/di/dependency_injection.dart';
import '../../../core/extension/extemsion.dart';
import '../../../core/models/product_details_model.dart';
import '../../../core/theming/colors.dart';
import '../../cart/logic/cart_cubit.dart';
import '../../cart/logic/cart_state.dart';
import '../../cart/ui/widgets/add_to_cart_button.dart';
import '../../favourite/logic/favourite_cubit.dart';
import '../../favourite/logic/favourite_state.dart';
import '../../favourite/ui/widgets/favorite_button.dart';
import '../logic/item_cubit.dart';
import '../logic/item_state.dart';

class ItemDetailsView extends StatelessWidget {
  const ItemDetailsView({
    super.key,
    required this.productdetails,
    required this.id,
  });
  final ProductdetailsModel productdetails;
  final dynamic id;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getit<ItemCubit>()..getitemdetails(id: productdetails.id),
        ),
        BlocProvider(
          create: (context) => getit<FavouriteCubit>()..getallfavourites(),
        ),
        BlocProvider(create: (context) => getit<CartCubit>()),
      ],
      child: BlocListener<CartCubit, CartState>(
        listener: (context, cartState) {
          if (cartState is CartSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Added to cart successfully! ✓'),
                duration: const Duration(seconds: 2),
                backgroundColor: Colors.green,
              ),
            );
          } else if (cartState is CartError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(cartState.message),
                duration: const Duration(seconds: 2),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: BlocBuilder<ItemCubit, ItemState>(
          builder: (context, state) {
            if (state is ItemLoading) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            if (state is ItemError) {
              return Scaffold(
                body: Center(
                  child: Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              );
            }
            if (state is ItemSuccess) {
              return _buildDetailsView(
                context,
                state.productDetailsResponse.data,
              );
            }

            // Initial state - استخدم البيانات المحلية
            return _buildDetailsView(context, productdetails);
          },
        ),
      ),
    );
  }

  Widget _buildDetailsView(BuildContext context, ProductdetailsModel product) {
    final rating = product.rating;
    final rawColors = product.colors.isNotEmpty
        ? product.colors
        : ['Red', 'Blue', 'Green', 'Black'];
    final colors = rawColors
        .expand((color) => color.split(RegExp(r'[/,|]+')))
        .map((color) => color.trim())
        .where((color) => color.isNotEmpty)
        .toSet()
        .toList();
    final images = <String>{
      if (product.imageUrl.trim().isNotEmpty) product.imageUrl.trim(),
      ...product.images
          .map((image) => image.trim())
          .where((image) => image.isNotEmpty),
    }.toList();
    final sizes = product.sizes
        .map((size) => size.trim())
        .where((size) => size.isNotEmpty)
        .where(
          (size) =>
              size.toLowerCase() == 'xs' ||
              size.toLowerCase() == 's' ||
              size.toLowerCase() == 'm' ||
              size.toLowerCase() == 'l' ||
              size.toLowerCase() == 'xl' ||
              size.toLowerCase() == 'xxl',
        )
        .toList();
    String selectedColor = colors.isNotEmpty ? colors[0] : 'Red';
    String? selectedSize = sizes.isNotEmpty ? sizes[0] : null;
    int selectedQuantity = 1;
    final pageController = PageController();

    return StatefulBuilder(
      builder: (context, setState) {
        return Scaffold(
          backgroundColor: ColorManager.primaryColor,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Single main image with bottom overlay gradient
                  SizedBox(
                    width: double.infinity,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 590,
                          width: double.infinity,
                          child: images.isEmpty
                              ? Image.asset(
                                  'assets/images/model1.jpg',
                                  fit: BoxFit.contain,
                                  alignment: Alignment.center,
                                )
                              : PageView.builder(
                                  controller: pageController,
                                  physics: const PageScrollPhysics(),
                                  itemCount: images.length,
                                  itemBuilder: (context, index) {
                                    final imageUrl = images[index];
                                    return CachedNetworkImage(
                                      imageUrl: imageUrl,
                                      fit: BoxFit.contain,
                                      alignment: Alignment.center,
                                      placeholder: (context, url) =>
                                          Container(color: Colors.grey[300]),
                                      errorWidget: (context, url, error) =>
                                          Container(
                                            color: Colors.grey[300],
                                            child: const Icon(Icons.image),
                                          ),
                                    );
                                  },
                                ),
                        ),
                        // Bottom gradient overlay for smooth overlap
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: IgnorePointer(ignoring: true),
                        ),
                        if (images.length > 1)
                          Positioned(
                            bottom: 16,
                            child: IgnorePointer(
                              ignoring: true,
                              child: SmoothPageIndicator(
                                controller: pageController,
                                count: images.length,
                                effect: ExpandingDotsEffect(
                                  activeDotColor: ColorManager.accentColor,
                                  dotColor: Colors.white.withOpacity(0.6),
                                  dotHeight: 6,
                                  dotWidth: 6,
                                  expansionFactor: 3,
                                ),
                              ),
                            ),
                          ),
                        // Buttons on the left side
                        Positioned(
                          left: 16,
                          top: 16,
                          child: Column(
                            children: [
                              _floatingButton(
                                icon: Icons.arrow_back,
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          ),
                        ),
                        // Favorite button on the right side
                        Positioned(
                          right: 16,
                          top: 16,
                          child: BlocBuilder<FavouriteCubit, FavouriteState>(
                            builder: (context, favouriteState) {
                              bool isFavorite = false;

                              if (favouriteState is FavouriteSuccess) {
                                isFavorite = favouriteState.productdetailsModel
                                    .any((fav) => fav.id == product.id);
                              }

                              return FavoriteButton(
                                isFavorite: isFavorite,
                                productId: product.id,
                                onSuccess: () {
                                  context
                                      .read<FavouriteCubit>()
                                      .getallfavourites();
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Details section under the ListView
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'New collection',
                          style: TextStyle(
                            fontSize: 25,
                            fontFamily: 'robotoslab',
                            fontWeight: FontWeight.bold,
                            color: ColorManager.accentColor,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          product.name,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '\$${product.price}',
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 12),
                            Row(
                              children: List.generate(
                                5,
                                (i) => Icon(
                                  Icons.star,
                                  color: i < rating.round()
                                      ? ColorManager.accentColor
                                      : Colors.grey.shade300,
                                  size: 14,
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              '(${product.numReviews} Reviews)',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Color selector
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 0),
                    child: Text(
                      'Color',
                      style: TextStyle(
                        fontSize: 23,
                        fontFamily: 'robotoslab',
                        fontWeight: FontWeight.bold,
                        color: ColorManager.accentColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Wrap(
                      spacing: 12.0,
                      runSpacing: 12.0,
                      children: [
                        // Color options
                        ...colors.map(
                          (color) => GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedColor = color;
                              });
                            },
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: color.colorByNameOr(Colors.grey),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: selectedColor == color
                                      ? Colors.transparent
                                      : Colors.grey.shade400,
                                  width: selectedColor == color ? 0 : 1,
                                ),
                              ),
                              child: selectedColor == color
                                  ? Icon(
                                      Icons.check,
                                      color:
                                          color
                                              .colorByNameOr(Colors.grey)
                                              .isDark
                                          ? Colors.white
                                          : Colors.black,
                                      size: 18,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),

                  // Quantity selector
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'QUANTITY',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.remove,
                                  color: ColorManager.accentColor,
                                ),
                                onPressed: selectedQuantity > 1
                                    ? () {
                                        setState(() {
                                          selectedQuantity--;
                                        });
                                      }
                                    : null,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 8,
                                ),
                                child: Text(
                                  '$selectedQuantity',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.add,
                                  color: ColorManager.accentColor,
                                ),
                                onPressed: () {
                                  setState(() {
                                    selectedQuantity++;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),

                  if (sizes.isNotEmpty) ...[
                    // Size selector (placed after Color)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 0),
                      child: Row(
                        children: [
                          Text(
                            'SELECT SIZE',
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          // sizes
                          ...sizes.map(
                            (size) => GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedSize = size;
                                });
                              },
                              child: _sizeCircle(
                                size,
                                selected: selectedSize == size,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                  ],
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          'product details',
                          style: TextStyle(
                            fontSize: 23,
                            fontFamily: 'robotoslab',
                            fontWeight: FontWeight.bold,
                            color: ColorManager.accentColor,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          product.description,
                          softWrap: true,
                          overflow: TextOverflow.visible,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 16),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reviews',
                          style: TextStyle(
                            fontSize: 23,
                            fontFamily: 'robotoslab',
                            fontWeight: FontWeight.bold,
                            color: ColorManager.accentColor,
                          ),
                        ),
                        SizedBox(height: 16),
                        // Rating Overview Section
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left side - Average rating
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  rating.toStringAsFixed(1),
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Row(
                                  children: List.generate(
                                    5,
                                    (i) => Icon(
                                      Icons.star,
                                      color: i < rating.round()
                                          ? ColorManager.accentColor
                                          : Colors.grey.shade300,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 15),
                            // Right side - Rating breakdown
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _ratingBar(5, 80),
                                  SizedBox(height: 8),
                                  _ratingBar(4, 15),
                                  SizedBox(height: 8),
                                  _ratingBar(3, 3),
                                  SizedBox(height: 8),
                                  _ratingBar(2, 2),
                                  SizedBox(height: 8),
                                  _ratingBar(1, 0),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
          bottomNavigationBar: AddToCartButton(
            onPressed: () {
              // Add to cart action
              context.read<CartCubit>().addcart(
                productid: product.id,
                quantity: selectedQuantity,
                color: selectedColor,
                size: selectedSize,
              );
            },
          ),
        );
      },
    );
  }

  Widget _sizeCircle(String label, {required bool selected}) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: selected ? ColorManager.accentColor : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: selected ? ColorManager.accentColor : Colors.grey.shade300,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: ColorManager.accentColor.withOpacity(0.15),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _ratingBar(int stars, int percentage) {
    return Row(
      children: [
        SizedBox(
          width: 30,
          child: Text(
            '$stars',
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 6,
            margin: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(3),
            ),
            child: Stack(
              children: [
                Container(
                  height: 6,
                  width: (percentage / 100) * 100,
                  decoration: BoxDecoration(
                    color: ColorManager.accentColor,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 8),
        SizedBox(
          width: 30,
          child: Text(
            '$percentage%',
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _floatingButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon),
        color: Colors.black,
        iconSize: 24,
        onPressed: onPressed,
      ),
    );
  }
}
