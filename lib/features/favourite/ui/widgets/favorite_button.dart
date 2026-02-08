import 'package:ecommerce/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/favourite_cubit.dart';
import '../../logic/favourite_state.dart';

class FavoriteButton extends StatefulWidget {
  final String productId;
  final bool isFavorite;
  final VoidCallback? onSuccess;

  const FavoriteButton({
    super.key,
    required this.productId,
    required this.isFavorite,
    this.onSuccess,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();

    _isFavorite = widget.isFavorite;
  }

  @override
  void didUpdateWidget(FavoriteButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update _isFavorite when widget is rebuilt with new isFavorite value
    if (oldWidget.productId != widget.productId ||
        oldWidget.isFavorite != widget.isFavorite) {
      _isFavorite = widget.isFavorite;
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildContent(context);
  }

  Widget _buildContent(BuildContext context) {
    return BlocConsumer<FavouriteCubit, FavouriteState>(
      listener: (context, state) {
        if (state is FavouriteError) {
          // Revert on error
          setState(() {
            _isFavorite = !_isFavorite;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        } else if (state is FavouriteAdded &&
            state.productId == widget.productId) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Added to favorites!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 1),
            ),
          );
          widget.onSuccess?.call();
        } else if (state is FavouriteRemoved &&
            state.productId == widget.productId) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Removed from favorites!'),
              backgroundColor: ColorManager.accentColor,
              duration: Duration(seconds: 1),
            ),
          );
          widget.onSuccess?.call();
        }
      },
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            // Toggle immediately for instant feedback
            setState(() {
              _isFavorite = !_isFavorite;
            });

            if (!_isFavorite) {
              context.read<FavouriteCubit>().removefavourites(
                productid: widget.productId,
              );
            } else {
              context.read<FavouriteCubit>().addfavourites(
                productid: widget.productId,
              );
            }
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 4),
              ],
            ),
            child: state is FavouriteLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite
                        ? const Color.fromARGB(255, 254, 29, 13)
                        : Colors.black,
                    size: 18,
                  ),
          ),
        );
      },
    );
  }
}
