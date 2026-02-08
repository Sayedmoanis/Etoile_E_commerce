import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/dependency_injection.dart';
import '../../../core/theming/colors.dart';
import '../../favourite/logic/favourite_cubit.dart';
import '../../favourite/logic/favourite_state.dart';
import '../../favourite/ui/widgets/favorite_button.dart';
import '../../item/ui/item_details_view.dart';
import '../logic/category_cubit.dart';
import '../logic/category_state.dart';
import '../logic/category_type.dart';
import 'item_logo.dart';

class ItemListView extends StatelessWidget {
  final CategoryType categoryType;

  const ItemListView({super.key, required this.categoryType});

  void _fetchCategoryData(CategoryCubit cubit) {
    switch (categoryType) {
      case CategoryType.trending:
        cubit.gettrending();
        break;
      case CategoryType.mostRecent:
        cubit.getmostrecent();
        break;
      case CategoryType.topRated:
        cubit.gettoprated();
        break;
      case CategoryType.newArrivals:
        cubit.getnewarrivals();
        break;
      case CategoryType.bestSellers:
        cubit.getbestsellers();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          const ItemLogo(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                categoryType.displayName,
                style: TextStyle(
                  fontSize: 28.0,
                  fontFamily: 'robotoslab',
                  fontWeight: FontWeight.bold,
                  color: ColorManager.accentColor,
                ),
              ),
            ),
          ),
          Expanded(
            child: MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) {
                    final cubit = getit<CategoryCubit>();
                    _fetchCategoryData(cubit);
                    return cubit;
                  },
                ),
                BlocProvider(
                  create: (context) =>
                      getit<FavouriteCubit>()..getallfavourites(),
                ),
              ],
              child: BlocBuilder<CategoryCubit, CategoryState>(
                builder: (context, state) {
                  if (state is CategoryLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is CategoryError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  if (state is CategorySuccess) {
                    final products = state.categorymodel.data;
                    return BlocBuilder<FavouriteCubit, FavouriteState>(
                      builder: (context, favouriteState) {
                        final favoriteIds = <dynamic>{};
                        if (favouriteState is FavouriteSuccess) {
                          for (final item
                              in favouriteState.productdetailsModel) {
                            favoriteIds.add(item.id);
                          }
                        }
                        return GridView.builder(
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
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            final product = products[index];
                            return StatefulBuilder(
                              builder: (context, setState) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // صورة المنتج مع زر المفضلة والنقطة الخضراء
                                    Expanded(
                                      child: Stack(
                                        children: [
                                          // صورة المنتج (قابلة للضغط)
                                          Material(
                                            color: Colors.transparent,
                                            child: InkWell(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        ItemDetailsView(
                                                          productdetails:
                                                              product,
                                                          id: product.id,
                                                        ),
                                                  ),
                                                );
                                              },
                                              child: Container(
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  color: Colors.grey[200],
                                                ),
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: CachedNetworkImage(
                                                    imageUrl: product.imageUrl,
                                                    fit: BoxFit.cover,
                                                    placeholder:
                                                        (context, url) =>
                                                            Container(
                                                              color: Colors
                                                                  .grey[300],
                                                            ),
                                                    errorWidget:
                                                        (
                                                          context,
                                                          url,
                                                          error,
                                                        ) => Container(
                                                          color:
                                                              Colors.grey[300],
                                                          child: const Icon(
                                                            Icons.image,
                                                            color: Colors.grey,
                                                          ),
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          // زر المفضلة - أعلى يسار
                                          Positioned(
                                            top: 8,
                                            left: 8,
                                            child: FavoriteButton(
                                              isFavorite: favoriteIds.contains(
                                                product.id,
                                              ),
                                              productId: product.id,
                                              onSuccess: () {
                                                context
                                                    .read<FavouriteCubit>()
                                                    .getallfavourites();
                                              },
                                            ),
                                          ),

                                          // التقييم مع النجمة - أسفل يمين الصورة
                                          Positioned(
                                            bottom: 8,
                                            right: 8,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 6,
                                                    vertical: 3,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: Colors.black87,
                                                borderRadius:
                                                    BorderRadius.circular(6),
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
                                                  const Text(
                                                    '4.5',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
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
                                    // اسم المنتج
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
                                    // السعر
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
                            );
                          },
                        );
                      },
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
