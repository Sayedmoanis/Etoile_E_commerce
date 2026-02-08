import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theming/colors.dart';
import '../../item/ui/item_details_view.dart';
import '../logic/favourite_cubit.dart';
import '../logic/favourite_state.dart';
import 'widgets/favorite_button.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      appBar: AppBar(
        backgroundColor: ColorManager.primaryColor,
        elevation: 0,
        title: const Text(
          'My Favorites',
          style: TextStyle(
            fontFamily: 'Poppins',
            color: ColorManager.accentColor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: BlocConsumer<FavouriteCubit, FavouriteState>(
        listener: (context, state) {
          // Call API only on initial state
          if (state is FavouriteInitial) {
            context.read<FavouriteCubit>().getallfavourites();
          }
        },
        builder: (context, state) {
          if (state is FavouriteInitial || state is FavouriteLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is FavouriteError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          if (state is FavouriteSuccess) {
            if (state.productdetailsModel.isEmpty) {
              return const Center(
                child: Text(
                  'No favorites yet',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              );
            }
            return SafeArea(
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.59,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 40,
                ),
                itemCount: state.productdetailsModel.length,
                itemBuilder: (context, index) {
                  final productResponse = state.productdetailsModel[index];
                  final product = productResponse;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            // Product image with rounded corners
                            InkWell(
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ItemDetailsView(
                                      productdetails: product,
                                      id: product.id,
                                    ),
                                  ),
                                );
                                if (!context.mounted) {
                                  return;
                                }
                                context
                                    .read<FavouriteCubit>()
                                    .getallfavourites();
                              },
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.grey[200],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CachedNetworkImage(
                                    imageUrl: product.imageUrl,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) =>
                                        Container(color: Colors.grey[300]),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                          color: Colors.grey[300],
                                          child: const Icon(
                                            Icons.image,
                                            color: Colors.grey,
                                          ),
                                        ),
                                  ),
                                ),
                              ),
                            ),
                            // Favorite button - top-right
                            Positioned(
                              top: 8,
                              right: 8,
                              child: FavoriteButton(
                                isFavorite: true,
                                productId: product.id,
                                onSuccess: () {
                                  // Refresh the list after removing from favorites
                                  context
                                      .read<FavouriteCubit>()
                                      .getallfavourites();
                                },
                              ),
                            ),
                            // Rating - bottom-right
                            Positioned(
                              bottom: 8,
                              right: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black87,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 12,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      product.rating.toStringAsFixed(1),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Product name
                      Text(
                        product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Product price
                      Text(
                        '\$${product.price}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Add to cart button
                      // SizedBox(
                      //   width: double.infinity,
                      //   child: ElevatedButton(
                      //     style: ElevatedButton.styleFrom(
                      //       backgroundColor: ColorManager.accentColor,
                      //       shape: RoundedRectangleBorder(
                      //         borderRadius: BorderRadius.circular(8),
                      //       ),
                      //       padding: const EdgeInsets.symmetric(vertical: 10),
                      //     ),
                      //     onPressed: () {
                      //       // Add to cart logic
                      //     },
                      //     child: const Text(
                      //       'Add to Cart',
                      //       style: TextStyle(
                      //         color: Colors.white,
                      //         fontSize: 12,
                      //         fontWeight: FontWeight.bold,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                    ],
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
