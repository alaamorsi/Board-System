import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:board_system/core/core.dart';
import '../../data/models/product_model.dart';
import '../../data/models/category_model.dart';
import '../cubit/products_cubit.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../../l10n/app_localizations.dart';

class ProductTile extends StatelessWidget {
  final ProductModel product;
  final List<CategoryModel> allCategories;

  const ProductTile({
    super.key,
    required this.product,
    required this.allCategories,
  });

  Color _stockColor(int threshold) {
    if (product.isOutOfStock) return AppColors.error;
    if (product.isLowStock(threshold)) return AppColors.warning;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final settingsState = context.watch<SettingsCubit>().state;
    final currency = settingsState.currencyCode;
    final threshold = settingsState.lowStockThreshold;
    final stockColor = _stockColor(threshold);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 8,
          height: 40,
          decoration: BoxDecoration(
            color: stockColor,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        title: Text(product.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.priceWithCurrency(product.price.toStringAsFixed(2), currency)),
            if (product.description != null && product.description!.isNotEmpty)
              Text(
                product.description!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).textTheme.bodySmall?.color?.withValues(alpha: 0.7),
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: stockColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                t.stockLabel(product.stockQuantity),
                style: TextStyle(
                  color: stockColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.edit, size: 18),
              tooltip: t.editProduct,
              onPressed: () => _showEditProductDialog(context),
            ),
            IconButton(
              icon: const Icon(Icons.delete, size: 18),
              tooltip: t.deleteProduct,
              onPressed: () => _showDeleteProductDialog(context),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditProductDialog(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final nameController = TextEditingController(text: product.name);
    final priceController = TextEditingController(text: product.price.toString());
    final stockController = TextEditingController(text: product.stockQuantity.toString());
    final descController = TextEditingController(text: product.description ?? '');
    String selectedCategoryId = product.categoryId;

    String? nameError;
    String? priceError;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(t.editProduct),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selectedCategoryId,
                  decoration: InputDecoration(labelText: t.category),
                  items: allCategories
                      .map((c) => DropdownMenuItem(
                            value: c.id,
                            child: Text(c.name),
                          ))
                      .toList(),
                  onChanged: (v) =>
                      setDialogState(() => selectedCategoryId = v!),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: t.productNameLabel,
                    errorText: nameError,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  decoration: InputDecoration(
                    labelText: t.productDescription,
                    hintText: t.productDescriptionHint,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: t.priceEgp,
                    errorText: priceError,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: stockController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: t.stockQuantity),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () {
                final name = nameController.text.trim();
                final price = double.tryParse(priceController.text) ?? -1;
                final stock = int.tryParse(stockController.text) ?? product.stockQuantity;
                final desc = descController.text.trim();

                bool valid = true;
                if (name.isEmpty) {
                  setDialogState(() => nameError = t.nameRequired);
                  valid = false;
                } else {
                  setDialogState(() => nameError = null);
                }

                if (price <= 0) {
                  setDialogState(() => priceError = t.priceRequired);
                  valid = false;
                } else {
                  setDialogState(() => priceError = null);
                }

                if (valid) {
                  context.read<ProductsCubit>().updateProduct(
                        product.copyWith(
                          name: name,
                          price: price,
                          stockQuantity: stock,
                          categoryId: selectedCategoryId,
                          description: desc.isNotEmpty ? desc : null,
                        ),
                      );
                  Navigator.pop(ctx);
                }
              },
              child: Text(t.save),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteProductDialog(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.deleteProduct),
        content: Text(t.deleteProductConfirm(product.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(t.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            onPressed: () {
              context.read<ProductsCubit>().deleteProduct(product.id);
              Navigator.pop(ctx);
            },
            child: Text(t.delete),
          ),
        ],
      ),
    );
  }
}
