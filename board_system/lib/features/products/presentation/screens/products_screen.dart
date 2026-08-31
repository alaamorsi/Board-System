import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'package:board_system/core/core.dart';
import '../../data/models/product_model.dart';
import '../../data/models/category_model.dart';
import '../cubit/products_cubit.dart';
import '../widgets/category_section.dart';
import '../../../../l10n/app_localizations.dart';

/// Products management screen — add categories, add/edit/delete products.
class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProductsCubit>().loadData();
    context.read<ProductsCubit>().clearSearch();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        final t = AppLocalizations.of(context)!;
        return Column(
          children: [
            // ── Search Bar + Actions ──
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsivePadding.horizontal(context),
                vertical: 12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: t.searchProducts,
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      onChanged: (v) =>
                          context.read<ProductsCubit>().search(v),
                    ),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    onPressed: () => _showAddCategoryDialog(context),
                    icon: const Icon(Icons.category),
                    label: Text(t.category),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: state.categories.isEmpty
                        ? null
                        : () => _showAddProductDialog(context, state),
                    icon: const Icon(Icons.add),
                    label: Text(t.product),
                  ),
                ],
              ),
            ),

            // ── Products List ──
            Expanded(
              child: state.categories.isEmpty || (state.filteredProducts.isEmpty && state.searchQuery.isNotEmpty)
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.inventory_2_outlined,
                            size: 80,
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withValues(alpha: 0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.categories.isEmpty
                                ? t.noCategoriesYet
                                : t.noProductsFound,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                        padding: EdgeInsets.symmetric(
                          horizontal: ResponsivePadding.horizontal(context),
                        ),
                        itemCount: state.categories.length,
                        itemBuilder: (context, index) {
                          final category = state.categories[index];
                          final products = state.productsByCategory[category.id];
                          if (products == null || products.isEmpty) {
                            if (state.searchQuery.isNotEmpty) {
                              return const SizedBox.shrink();
                            }
                          }
                          return CategorySection(
                            category: category,
                            products: products ?? [],
                            allCategories: state.categories,
                          );
                        },
                      ),
            ),
          ],
        );
      },
    );
  }

  void _showAddCategoryDialog(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    String? errorText;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(t.addCategory),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: InputDecoration(
              labelText: t.categoryName,
              hintText: t.categoryHint,
              errorText: errorText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () {
                final name = controller.text.trim();
                if (name.isEmpty) {
                  setDialogState(() => errorText = t.nameRequired);
                  return;
                }
                context.read<ProductsCubit>().addCategory(
                      CategoryModel(
                        id: const Uuid().v4(),
                        name: name,
                      ),
                    );
                Navigator.pop(ctx);
              },
              child: Text(t.add),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddProductDialog(BuildContext context, ProductsState state) {
    final t = AppLocalizations.of(context)!;
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final stockController = TextEditingController();
    final descController = TextEditingController();
    String selectedCategoryId = state.categories.first.id;

    String? nameError;
    String? priceError;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(t.addProduct),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selectedCategoryId,
                  decoration: InputDecoration(labelText: t.category),
                  items: state.categories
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
                    hintText: t.productHint,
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
                    hintText: t.priceHint,
                    errorText: priceError,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: stockController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: t.stockQuantity,
                    hintText: t.stockHint,
                  ),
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
                final stock = int.tryParse(stockController.text) ?? 0;
                final description = descController.text.trim();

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
                  context.read<ProductsCubit>().addProduct(
                        ProductModel(
                          id: const Uuid().v4(),
                          name: name,
                          price: price,
                          stockQuantity: stock,
                          categoryId: selectedCategoryId,
                          description: description.isNotEmpty ? description : null,
                        ),
                      );
                  Navigator.pop(ctx);
                }
              },
              child: Text(t.add),
            ),
          ],
        ),
      ),
    );
  }
}
