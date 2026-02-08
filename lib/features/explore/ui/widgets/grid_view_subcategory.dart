import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/theming/colors.dart';
import '../../../favourite/logic/favourite_cubit.dart';
import '../../../favourite/logic/favourite_state.dart';
import '../../../favourite/ui/widgets/favorite_button.dart';
import '../../../item/ui/item_details_view.dart';
import '../../logic/explore_cubit.dart';
import '../../logic/explore_state.dart';

class GridViewSubcategory extends StatefulWidget {
  const GridViewSubcategory({
    super.key,
    required this.value,
    required this.exploreCubit,
  });

  final String value;
  final ExploreCubit exploreCubit;

  @override
  State<GridViewSubcategory> createState() => _GridViewSubcategoryState();
}

class _GridViewSubcategoryState extends State<GridViewSubcategory> {
  @override
  void initState() {
    super.initState();
    // Call getProducts when first opening
    widget.exploreCubit.getProducts(value: widget.value);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getit<FavouriteCubit>()..getallfavourites(),
      child: Scaffold(
        backgroundColor: ColorManager.primaryColor,

        body: BlocBuilder<ExploreCubit, ExploreState>(
          bloc: widget.exploreCubit,
          builder: (context, state) {
            if (state is ExploreProductLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ExploreProductError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }
            if (state is ExploreProductSuccess) {
              return BlocBuilder<FavouriteCubit, FavouriteState>(
                builder: (context, favouriteState) {
                  final favoriteIds = <String>{};
                  if (favouriteState is FavouriteSuccess) {
                    for (final item in favouriteState.productdetailsModel) {
                      favoriteIds.add(item.id);
                    }
                  }

                  return SafeArea(
                    child: GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 6,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.59,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 40,
                          ),
                      itemCount: state.productsResponse.data.length,
                      itemBuilder: (context, index) {
                        final product = state.productsResponse.data[index];
                        final isFavorite =
                            favoriteIds.contains(product.id) ||
                            product.isFavourite;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  // Product image with rounded corners
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ItemDetailsView(
                                            productdetails: product,
                                            id: product.id,
                                          ),
                                        ),
                                      );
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
                                              Container(
                                                color: Colors.grey[300],
                                              ),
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
                                  // Favorite button - top-left
                                  Positioned(
                                    top: 8,
                                    left: 8,
                                    child: FavoriteButton(
                                      key: ValueKey(product.id),
                                      isFavorite: isFavorite,
                                      productId: product.id,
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
                          ],
                        );
                      },
                    ),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
