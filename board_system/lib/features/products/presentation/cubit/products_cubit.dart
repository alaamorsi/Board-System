import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/product_model.dart';
import '../../data/models/category_model.dart';
import '../../../../core/storage/hive_service.dart';

/// State that holds both categories and products.
class ProductsState {
  final List<CategoryModel> categories;
  final List<ProductModel> products;
  final String searchQuery;

  const ProductsState({
    this.categories = const [],
    this.products = const [],
    this.searchQuery = '',
  });

  /// Products filtered by search query.
  List<ProductModel> get filteredProducts {
    if (searchQuery.isEmpty) return products;
    final q = searchQuery.toLowerCase();
    return products
        .where((p) => p.name.toLowerCase().contains(q))
        .toList();
  }

  /// Products grouped by category.
  Map<String, List<ProductModel>> get productsByCategory {
    final map = <String, List<ProductModel>>{};
    for (final product in filteredProducts) {
      map.putIfAbsent(product.categoryId, () => []).add(product);
    }
    return map;
  }

  /// Get category name by id.
  String categoryName(String categoryId) {
    return categories
        .firstWhere(
          (c) => c.id == categoryId,
          orElse: () => CategoryModel(id: '', name: 'Unknown'),
        )
        .name;
  }

  /// Products with low stock (quantity ≤ threshold, default 5).
  List<ProductModel> lowStockProducts([int threshold = 5]) =>
      products.where((p) => p.stockQuantity <= threshold && p.stockQuantity >= 0).toList();

  /// Convenience getter with default threshold for widgets that don't have settings access.
  List<ProductModel> get defaultLowStockProducts => lowStockProducts();

  ProductsState copyWith({
    List<CategoryModel>? categories,
    List<ProductModel>? products,
    String? searchQuery,
  }) {
    return ProductsState(
      categories: categories ?? this.categories,
      products: products ?? this.products,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit() : super(const ProductsState()) {
    loadData();
  }

  void loadData() {
    final categories = HiveService.categoriesBox.values.toList();
    final products = HiveService.productsBox.values.toList();
    emit(state.copyWith(categories: categories, products: products));
  }

  // ── Categories ──

  Future<void> addCategory(CategoryModel category) async {
    await HiveService.categoriesBox.put(category.id, category);
    loadData();
  }

  Future<void> updateCategory(String id, String newName) async {
    final category = HiveService.categoriesBox.get(id);
    if (category != null) {
      category.name = newName;
      await category.save();
      loadData();
    }
  }

  Future<void> deleteCategory(String id) async {
    // Also delete all products in this category
    final productsToDelete = state.products
        .where((p) => p.categoryId == id)
        .toList();
    for (final p in productsToDelete) {
      await HiveService.productsBox.delete(p.id);
    }
    await HiveService.categoriesBox.delete(id);
    loadData();
  }

  // ── Products ──

  Future<void> addProduct(ProductModel product) async {
    await HiveService.productsBox.put(product.id, product);
    loadData();
  }

  Future<void> updateProduct(ProductModel product) async {
    final existing = HiveService.productsBox.get(product.id);
    if (existing != null) {
      existing.name = product.name;
      existing.price = product.price;
      existing.stockQuantity = product.stockQuantity;
      existing.categoryId = product.categoryId;
      await existing.save();
      loadData();
    }
  }

  Future<void> deleteProduct(String id) async {
    await HiveService.productsBox.delete(id);
    loadData();
  }

  /// Reduce stock when an order is placed.
  Future<void> reduceStock(String productId, int quantity) async {
    final product = HiveService.productsBox.get(productId);
    if (product != null) {
      product.stockQuantity =
          (product.stockQuantity - quantity).clamp(0, product.stockQuantity);
      await product.save();
      loadData();
    }
  }

  /// Restore stock when an order is deleted.
  Future<void> restoreStock(String productId, int quantity) async {
    final product = HiveService.productsBox.get(productId);
    if (product != null) {
      product.stockQuantity = product.stockQuantity + quantity;
      await product.save();
      loadData();
    }
  }

  void search(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void clearSearch() {
    emit(state.copyWith(searchQuery: ''));
  }
}
