import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'package:board_system/core/core.dart';
import '../../data/models/order_model.dart';
import '../cubit/orders_cubit.dart';
import '../../../products/data/models/product_model.dart';
import '../../../products/presentation/cubit/products_cubit.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../../l10n/app_localizations.dart';

class NewOrderDialog extends StatefulWidget {
  const NewOrderDialog({super.key});

  @override
  State<NewOrderDialog> createState() => _NewOrderDialogState();
}

class _NewOrderDialogState extends State<NewOrderDialog> {
  final List<_CartItem> _cart = [];
  String? _selectedCategoryId;
  String? _selectedProductId;
  final _quantityController = TextEditingController(text: '1');

  int get _parsedQty => int.tryParse(_quantityController.text) ?? 0;

  @override
  void initState() {
    super.initState();
    _quantityController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  double get _total =>
      _cart.fold(0.0, (sum, item) => sum + item.unitPrice * item.quantity);

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final currency = context.watch<SettingsCubit>().state.currencyCode;

    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, productsState) {
        Iterable<ProductModel> filteredProducts = productsState.products
            .where((p) => p.stockQuantity > 0);

        if (_selectedCategoryId != null) {
          filteredProducts = filteredProducts.where((p) => p.categoryId == _selectedCategoryId);
        }

        final availableProducts = filteredProducts.toList();

        // Safety check: if selected product is no longer in availableProducts, reset selection
        final isProductAvailable = availableProducts.any((p) => p.id == _selectedProductId);
        final currentProductId = isProductAvailable ? _selectedProductId : null;

        return AlertDialog(
          title: Text(t.newOrder),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ── Category Filter ──
                  DropdownButtonFormField<String>(
                    initialValue: _selectedCategoryId,
                    decoration: InputDecoration(
                      labelText: t.filterCategoryOptional,
                      isDense: true,
                    ),
                    items: [
                      DropdownMenuItem(
                        value: null,
                        child: Text(t.allCategories),
                      ),
                      ...productsState.categories.map((c) => DropdownMenuItem(
                            value: c.id,
                            child: Text(c.name),
                          )),
                    ],
                    onChanged: (v) {
                      setState(() {
                        _selectedCategoryId = v;
                        _selectedProductId = null; // reset product selection
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // ── Product selector & Qty ──
                  LayoutBuilder(
                    builder: (context, outerConstraints) {
                      final isNarrow = outerConstraints.maxWidth < 400;

                      final productDropdown = DropdownButtonFormField<String>(
                        key: ValueKey('product-dropdown-${_selectedCategoryId ?? "all"}-$currentProductId'),
                        initialValue: currentProductId,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: t.searchOrSelectProduct,
                          isDense: true,
                        ),
                        items: availableProducts
                            .map((p) => DropdownMenuItem<String>(
                                  value: p.id,
                                  child: Text(
                                    t.productNameWithStock(p.name, p.stockQuantity),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ))
                            .toList(),
                        onChanged: (v) {
                          setState(() => _selectedProductId = v);
                        },
                      );

                      if (isNarrow) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            productDropdown,
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    controller: _quantityController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: t.qtyLabel,
                                      isDense: true,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: FilledButton.icon(
                                    icon: const Icon(Icons.add),
                                    label: Text(t.add),
                                    onPressed: currentProductId == null || _parsedQty <= 0
                                        ? null
                                        : () => _addToCart(productsState, currentProductId),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      }

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            flex: 3,
                            child: productDropdown,
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 80,
                            child: TextField(
                              controller: _quantityController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: t.qtyLabel,
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4.0),
                            child: FilledButton.icon(
                              icon: const Icon(Icons.add),
                              label: Text(t.add),
                              onPressed: currentProductId == null || _parsedQty <= 0
                                  ? null
                                  : () => _addToCart(productsState, currentProductId),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 16),
                  const Divider(),

                  // ── Cart ──
                  if (_cart.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Center(child: Text(t.cartIsEmpty)),
                    )
                  else
                    ..._cart.asMap().entries.map(
                          (entry) => ListTile(
                            dense: true,
                            title: Text(entry.value.productName),
                            subtitle: Text(
                              t.quantityTimesPrice(
                                entry.value.quantity,
                                t.priceWithCurrency(entry.value.unitPrice.toStringAsFixed(2), currency),
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  t.priceWithCurrency((entry.value.unitPrice * entry.value.quantity).toStringAsFixed(2), currency),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.remove_circle, size: 18),
                                  onPressed: () {
                                    setState(() {
                                      _cart.removeAt(entry.key);
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),

                  if (_cart.isNotEmpty) ...[
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        t.totalWithPrice(t.priceWithCurrency(_total.toStringAsFixed(2), currency)),
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: _cart.isEmpty ? null : _submitOrder,
              child: Text(t.submitOrder),
            ),
          ],
        );
      },
    );
  }

  void _addToCart(ProductsState productsState, String productId) {
    final product = productsState.products
        .firstWhere((p) => p.id == productId);
    final quantity = int.tryParse(_quantityController.text) ?? 1;

    if (quantity <= 0) return;

    final existingIndex =
        _cart.indexWhere((c) => c.productId == product.id);
    final totalInCart = existingIndex >= 0 ? _cart[existingIndex].quantity : 0;

    if (totalInCart + quantity > product.stockQuantity) {
      final t = AppLocalizations.of(context)!;
      showTopNotification(
        context,
        message: t.notEnoughStock(product.stockQuantity - totalInCart),
        type: NotificationType.error,
      );
      return;
    }

    setState(() {
      if (existingIndex >= 0) {
        _cart[existingIndex] = _CartItem(
          productId: product.id,
          productName: product.name,
          unitPrice: product.price,
          quantity: _cart[existingIndex].quantity + quantity,
        );
      } else {
        _cart.add(_CartItem(
          productId: product.id,
          productName: product.name,
          unitPrice: product.price,
          quantity: quantity,
        ));
      }
      _quantityController.text = '1';
    });
  }

  void _submitOrder() {
    final t = AppLocalizations.of(context)!;
    final currency = context.read<SettingsCubit>().state.currencyCode;

    final order = OrderModel(
      id: const Uuid().v4(),
      items: _cart
          .map((c) => OrderItemModel(
                productId: c.productId,
                productName: c.productName,
                unitPrice: c.unitPrice,
                quantity: c.quantity,
              ))
          .toList(),
      totalPrice: _total,
    );

    context.read<OrdersCubit>().createOrder(order);
    Navigator.pop(context);

    ScaffoldMessenger.of(context).clearSnackBars();
    showTopNotification(
      context,
      message: t.orderSubmitted(t.priceWithCurrency(_total.toStringAsFixed(2), currency)),
      type: NotificationType.success,
    );
  }
}

class _CartItem {
  final String productId;
  final String productName;
  final double unitPrice;
  final int quantity;

  _CartItem({
    required this.productId,
    required this.productName,
    required this.unitPrice,
    required this.quantity,
  });
}
