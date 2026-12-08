import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/currency_formatter.dart';
import 'package:nijaao_com/app/models/product_model.dart';
import 'package:nijaao_com/app/providers/cart_provider.dart';

class QuickViewDialog extends ConsumerStatefulWidget {
  final ProductModel product;

  const QuickViewDialog({super.key, required this.product});

  @override
  ConsumerState<QuickViewDialog> createState() => _QuickViewDialogState();
}

class _QuickViewDialogState extends ConsumerState<QuickViewDialog> {
  late ProductVariant? _selectedVariant;
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    _selectedVariant = widget.product.variants.isNotEmpty
        ? widget.product.variants.first
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final double currentPrice = _selectedVariant?.price ?? widget.product.price;
    final double? comparePrice =
        _selectedVariant?.compareAtPrice ?? widget.product.compareAtPrice;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 650),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.product.categoryName.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondaryNaturalGreen,
                      letterSpacing: 1.0,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close,
                        color: AppColors.textMutedGreyGreen),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                widget.product.name,
                style: const TextStyle(
                  fontFamily: 'Playfair Display',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textCharcoal,
                ),
              ),
              Text(
                widget.product.nameBengali,
                style: const TextStyle(
                  fontFamily: 'Hind Siliguri',
                  fontSize: 16,
                  color: AppColors.secondaryNaturalGreen,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    CurrencyFormatter.formatWithSymbol(currentPrice),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDarkGreen,
                    ),
                  ),
                  if (comparePrice != null && comparePrice > currentPrice) ...[
                    const SizedBox(width: 12),
                    Text(
                      CurrencyFormatter.formatWithSymbol(comparePrice),
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textLight,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              Text(
                widget.product.description,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: AppColors.textCharcoal,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.product.descriptionBengali,
                style: const TextStyle(
                  fontFamily: 'Hind Siliguri',
                  fontSize: 14,
                  height: 1.5,
                  color: AppColors.textMutedGreyGreen,
                ),
              ),
              const SizedBox(height: 20),
              if (widget.product.variants.isNotEmpty) ...[
                const Text(
                  'Select Variant / Package Size:',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textCharcoal,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children: widget.product.variants.map((variant) {
                    final isSelected = _selectedVariant?.id == variant.id;
                    return ChoiceChip(
                      label: Text(variant.weightOrVolume),
                      selected: isSelected,
                      selectedColor: AppColors.primaryDarkGreen,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.textWhite
                            : AppColors.primaryDarkGreen,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedVariant = variant;
                          });
                        }
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
              ],
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.borderLight),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove, size: 18),
                          onPressed: _quantity > 1
                              ? () => setState(() => _quantity--)
                              : null,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '$_quantity',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add, size: 18),
                          onPressed: () => setState(() => _quantity++),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryDarkGreen,
                        foregroundColor: AppColors.textWhite,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      icon: const Icon(Icons.shopping_bag_outlined),
                      label: const Text('Add to Shopping Cart'),
                      onPressed: () {
                        ref.read(cartNotifierProvider.notifier).addToCart(
                              widget.product,
                              variant: _selectedVariant,
                              quantity: _quantity,
                            );
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                'Added $_quantity x ${widget.product.name} to your cart!'),
                            backgroundColor: AppColors.primaryDarkGreen,
                            action: SnackBarAction(
                              label: 'CHECKOUT',
                              textColor: AppColors.warmGoldAccent,
                              onPressed: () => context.push('/cart'),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
