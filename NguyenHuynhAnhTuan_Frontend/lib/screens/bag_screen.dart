import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../state/app_state.dart';
import '../widgets/common_widgets.dart';
import '../services/backend_monitor.dart';
import 'checkout_screen.dart';
import 'product_detail_screen.dart';
import '../models/models.dart';

class BagScreen extends StatefulWidget {
  const BagScreen({super.key});

  @override
  State<BagScreen> createState() => _BagScreenState();
}

class _BagScreenState extends State<BagScreen> {
  final _state = AppState();
  final _promoCtrl = TextEditingController();
  PromoCode? _appliedPromo;

  double get _discount =>
      _appliedPromo != null ? _state.cartTotal * _appliedPromo!.discountPercent : 0;
  double get _finalTotal => _state.cartTotal - _discount;

  @override
  void dispose() {
    _promoCtrl.dispose();
    super.dispose();
  }

  void _applyPromo(PromoCode promo) {
    setState(() {
      _appliedPromo = promo;
      _promoCtrl.text = promo.code;
    });
  }

  void _clearPromo() {
    setState(() {
      _appliedPromo = null;
      _promoCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        final items = _state.cartItems;
        return Scaffold(
          backgroundColor: Colors.white,
          body: BackendAwareBody(
            child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('My Bag',
                          style: TextStyle(
                              fontSize: 28, fontWeight: FontWeight.w800)),
                      IconButton(
                          icon: const Icon(Icons.search), onPressed: () {}),
                    ],
                  ),
                ),

                Expanded(
                  child: items.isEmpty
                      ? const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.shopping_cart_outlined,
                                  size: 80, color: AppTheme.greyBorder),
                              SizedBox(height: 16),
                              Text('Your bag is empty',
                                  style: TextStyle(color: AppTheme.greyText)),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: items.length,
                          itemBuilder: (context, i) => _cartItemTile(items[i]),
                        ),
                ),

                if (items.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha:0.05),
                            offset: const Offset(0, 2),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _promoCtrl,
                              decoration: InputDecoration(
                                hintText: 'Enter your promo code',
                                hintStyle: const TextStyle(
                                    color: AppTheme.greyText, fontSize: 13),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 14),
                                suffixIcon: _appliedPromo != null
                                    ? GestureDetector(
                                        onTap: _clearPromo,
                                        child: const Icon(Icons.close, size: 18),
                                      )
                                    : null,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _showPromoCodes(context),
                            child: Container(
                              width: 36,
                              height: 36,
                              margin: const EdgeInsets.only(right: 8),
                              decoration: const BoxDecoration(
                                color: AppTheme.black,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.arrow_forward,
                                  color: Colors.white, size: 18),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  if (_appliedPromo != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _appliedPromo!.color.withValues(alpha:0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: _appliedPromo!.color.withValues(alpha:0.3)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.local_offer,
                                size: 14, color: _appliedPromo!.color),
                            const SizedBox(width: 6),
                            Text(
                              '${_appliedPromo!.discount.replaceAll('\n', ' ')} - ${_appliedPromo!.code}',
                              style: TextStyle(
                                  color: _appliedPromo!.color,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13),
                            ),
                            const Spacer(),
                            Text(
                              '-\$${_discount.toStringAsFixed(0)}',
                              style: TextStyle(
                                  color: _appliedPromo!.color,
                                  fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 12),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total amount:',
                            style: TextStyle(color: AppTheme.greyText)),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (_appliedPromo != null)
                              Text(
                                '\$${_state.cartTotal.toStringAsFixed(0)}',
                                style: const TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                    color: AppTheme.greyText,
                                    fontSize: 13),
                              ),
                            Text(
                              '\$${_finalTotal.toStringAsFixed(0)}',
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: RedButton(
                      text: 'CHECK OUT',
                      onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => CheckoutScreen(
                                    total: _finalTotal,
                                    discount: _discount,
                                    promoCode: _appliedPromo?.code,
                                  ))),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ],
            ),
          ),
          ),
        );
      },
    );
  }

  Widget _cartItemTile(CartItem cartItem) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>
                        ProductDetailScreen(product: cartItem.product))),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: cartItem.product.imageUrl.startsWith('asset:')
                ? Image.asset(
                    cartItem.product.imageUrl.replaceFirst('asset:', ''),
                    width: 80,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, st) =>
                        Container(width: 80, height: 100, color: AppTheme.grey),
                  )
                : CachedNetworkImage(imageUrl: cartItem.product.imageUrl,
                    width: 80,
                    height: 100,
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) =>
                        Container(width: 80, height: 100, color: AppTheme.grey),
                  ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(cartItem.product.name,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                Text(
                    'Color: ${cartItem.selectedColor}  Size: ${cartItem.selectedSize}',
                    style: const TextStyle(
                        color: AppTheme.greyText, fontSize: 12)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _qtyButton(Icons.remove, () {
                      _state.updateQuantity(cartItem, -1);
                    }),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('${cartItem.quantity}',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600)),
                    ),
                    _qtyButton(Icons.add, () {
                      _state.updateQuantity(cartItem, 1);
                    }),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              PopupMenuButton(
                icon:
                    const Icon(Icons.more_vert, color: AppTheme.greyText),
                itemBuilder: (_) => [
                  const PopupMenuItem(
                      value: 'fav',
                      child: Row(
                        children: [
                          Icon(Icons.favorite_border, size: 18),
                          SizedBox(width: 8),
                          Text('Add to favorites'),
                        ],
                      )),
                  const PopupMenuItem(
                      value: 'del',
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline, size: 18),
                          SizedBox(width: 8),
                          Text('Delete from the list'),
                        ],
                      )),
                ],
                onSelected: (v) {
                  if (v == 'del') _state.removeFromCart(cartItem);
                  if (v == 'fav') {
                    _state.toggleFavorite(cartItem.product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(_state.isFavorite(cartItem.product)
                            ? 'Added to favorites â¤ï¸'
                            : 'Removed from favorites'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 16),
              Text('\$${cartItem.product.price.toInt()}',
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.greyBorder),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(icon, size: 16),
      ),
    );
  }

  void _showPromoCodes(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => StatefulBuilder(
        builder: (ctx, setSheet) => DraggableScrollableSheet(
          initialChildSize: 0.65,
          expand: false,
          builder: (context, scrollCtrl) => Column(
            children: [
              const SizedBox(height: 12),
              Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                      color: AppTheme.greyBorder,
                      borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Enter your promo code',
                          filled: true,
                          fillColor: AppTheme.grey,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Your Promo Codes',
                      style: TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 15)),
                ),
              ),
              Expanded(
                child: ListView(
                  controller: scrollCtrl,
                  children: AppData.promoCodes
                      .map((p) => _promoTile(p, ctx))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _promoTile(PromoCode promo, BuildContext sheetCtx) {
    final isApplied = _appliedPromo?.code == promo.code;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
            color: isApplied ? promo.color : AppTheme.greyBorder, width: isApplied ? 1.5 : 1),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: promo.color,
              borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(7)),
              image: promo.imageUrl != null
                  ? DecorationImage(
                      image: NetworkImage(promo.imageUrl!),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                          Colors.black.withValues(alpha:0.3), BlendMode.darken),
                    )
                  : null,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(promo.discount.split('\n').first,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 28,
                          height: 1.1)),
                  if (promo.discount.split('\n').length > 1)
                    Text(promo.discount.split('\n').last,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(promo.title,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(promo.code,
                    style: const TextStyle(
                        color: AppTheme.greyText, fontSize: 12)),
                Text(promo.validity,
                    style: const TextStyle(
                        color: AppTheme.greyText, fontSize: 11)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton(
              onPressed: () {
                _applyPromo(promo);
                Navigator.pop(sheetCtx);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isApplied ? Colors.grey : AppTheme.primary,
                minimumSize: const Size(60, 36),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(isApplied ? 'Applied' : 'Apply',
                  style: const TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}


