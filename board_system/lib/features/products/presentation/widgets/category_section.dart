import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:board_system/core/core.dart';
import '../../data/models/product_model.dart';
import '../../data/models/category_model.dart';
import '../cubit/products_cubit.dart';
import 'product_tile.dart';
import '../../../../l10n/app_localizations.dart';

class CategorySection extends StatelessWidget {
  final CategoryModel category;
  final List<ProductModel> products;
  final List<CategoryModel> allCategories;

  const CategorySection({
    super.key,
    required this.category,
    required this.products,
    required this.allCategories,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category header
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Text(
                category.name,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(width: 8),
              Text(
                '(${products.length})',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.edit, size: 18),
                tooltip: t.renameCategory,
                onPressed: () =>
                    _showRenameCategoryDialog(context, category, t),
              ),
              IconButton(
                icon: const Icon(Icons.delete, size: 18),
                tooltip: t.deleteCategory,
                onPressed: () =>
                    _showDeleteCategoryDialog(context, category, t),
              ),
            ],
          ),
        ),

        // Products in this category
        if (products.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              t.noProductsInCategory,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          )
        else
          ...products.map(
            (product) => ProductTile(
              product: product,
              allCategories: allCategories,
            ),
          ),
        const Divider(),
      ],
    );
  }

  void _showRenameCategoryDialog(
      BuildContext context, CategoryModel category, AppLocalizations t) {
    final controller = TextEditingController(text: category.name);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.renameCategory),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(labelText: t.categoryName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(t.cancel),
          ),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                context
                    .read<ProductsCubit>()
                    .updateCategory(category.id, name);
                Navigator.pop(ctx);
              }
            },
            child: Text(t.save),
          ),
        ],
      ),
    );
  }

  void _showDeleteCategoryDialog(
      BuildContext context, CategoryModel category, AppLocalizations t) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.deleteCategory),
        content: Text(
          t.deleteCategoryConfirm(category.name),
        ),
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
              context.read<ProductsCubit>().deleteCategory(category.id);
              Navigator.pop(ctx);
            },
            child: Text(t.delete),
          ),
        ],
      ),
    );
  }
}
