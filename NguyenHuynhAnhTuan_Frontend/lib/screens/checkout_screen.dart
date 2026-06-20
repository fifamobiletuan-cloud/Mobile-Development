import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/backend_monitor.dart';
import '../services/auth_service.dart';
import '../services/order_service.dart';
import '../state/app_state.dart';
import 'payment_screen.dart';
import 'main_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final double total;
  final double discount;
  final String? promoCode;

  const CheckoutScreen({
    super.key,
    required this.total,
    this.discount = 0,
    this.promoCode,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedDelivery = 'FedEx';
  int _selectedAddress = 0;
  int _selectedCard = 0;

  List<Map<String, String>> get _addresses {
    final userName = AuthService.currentUser?['name']?.toString() ?? 'User';
    AppState().initAddresses(userName);
    return AppState().shippingAddresses;
  }

  List<Map<String, dynamic>> get _cards {
    final userName = AuthService.currentUser?['name']?.toString() ?? 'User';
    AppState().initCards(userName);
    return AppState().paymentCards;
  }

  final _deliveryOptions = [
    {'name': 'FedEx', 'days': '3-5 days', 'price': 15.0, 'image': 'assets/images/FedEx.jpg'},
    {'name': 'USPS', 'days': '1-3 days', 'price': 20.0, 'image': 'assets/images/USPS.png'},
    {'name': 'DHL', 'days': '2-5 days', 'price': 18.0, 'image': 'assets/images/DHL.png'},
  ];

  double get _deliveryPrice =>
      _deliveryOptions.firstWhere((d) => d['name'] == _selectedDelivery)['price'] as double;

  double get _summary => widget.total + _deliveryPrice;

  @override
  Widget build(BuildContext context) {
    final addr = _addresses[_selectedAddress];
    final card = _cards[_selectedCard];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Checkout'),
      ),
      body: BackendAwareBody(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Shipping address',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.greyBorder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(addr['name']!,
                            style: const TextStyle(fontWeight: FontWeight.w600)),
                        Text(addr['address']!,
                            style: const TextStyle(
                                color: AppTheme.greyText, fontSize: 13)),
                        Text([addr['city'], addr['region'], addr['zip'], addr['country']]
                                .where((e) => e != null && e.trim().isNotEmpty)
                                .join(', '),
                            style: const TextStyle(
                                color: AppTheme.greyText, fontSize: 13)),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      final result = await Navigator.push<int>(
                        context,
                        MaterialPageRoute(
                            builder: (_) => ShippingAddressScreen(
                                  selectedIndex: _selectedAddress,
                                  onSelect: (i) {
                                    setState(() => _selectedAddress = i);
                                  },
                                )),
                      );
                      if (result != null) {
                        setState(() => _selectedAddress = result);
                      }
                    },
                    child: const Text('Change',
                        style: TextStyle(color: AppTheme.primary)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text('Payment',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.greyBorder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        (card['isVisa'] as bool? ?? false)
                            ? 'assets/images/visa.png'
                            : 'assets/images/mc.png',
                        width: 44,
                        height: 28,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 12),
                      Text('**** **** **** ${card['number']}',
                          style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                  TextButton(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => PaymentMethodsScreen(
                                  selectedIndex: _selectedCard,
                                  onSelect: (i) =>
                                      setState(() => _selectedCard = i),
                                ))),
                    child: const Text('Change',
                        style: TextStyle(color: AppTheme.primary)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text('Delivery method',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Row(
              children: _deliveryOptions.map((d) {
                final name = d['name'] as String;
                final selected = name == _selectedDelivery;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedDelivery = name),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 4),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: selected
                                ? AppTheme.primary
                                : AppTheme.greyBorder,
                            width: selected ? 1.5 : 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            d['image'] as String,
                            width: 60,
                            height: 28,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 4),
                          Text(d['days'] as String,
                              style: const TextStyle(
                                  color: AppTheme.greyText, fontSize: 11)),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            _summaryRow('Order:', '\$${widget.total.toStringAsFixed(0)}'),
            if (widget.discount > 0)
              _summaryRow('Promo (${widget.promoCode ?? ''}):',
                  '-\$${widget.discount.toStringAsFixed(0)}',
                  valueColor: Colors.green),
            _summaryRow('Delivery:', '\$${_deliveryPrice.toStringAsFixed(0)}'),
            _summaryRow('Summary:', '\$${_summary.toStringAsFixed(0)}',
                bold: true),

            const SizedBox(height: 20),
            RedButton(
              text: 'SUBMIT ORDER',
              onPressed: () async {
                final state = AppState();
                final user = AuthService.currentUser;

                final customerName = user?['name']?.toString() ?? 'Guest';
                final customerEmail = user?['email']?.toString() ?? '';
                final loginProvider = user?['provider']?.toString() ?? 'local';

                final addr = _addresses.isNotEmpty ? Map<String, dynamic>.from(_addresses[_selectedAddress]) : <String, dynamic>{};

                final card = _cards.isNotEmpty ? _cards[_selectedCard] : {};
                final cardType = (card['isVisa'] == true) ? 'Visa' : 'Mastercard';
                final cardStr = '$cardType ****${card['number'] ?? ''}';

                final deliveryOpt = _deliveryOptions.firstWhere(
                  (d) => d['name'] == _selectedDelivery,
                  orElse: () => _deliveryOptions.first,
                );
                final deliveryData = {
                  'name': deliveryOpt['name'],
                  'days': deliveryOpt['days'],
                  'price': deliveryOpt['price'],
                };

                final subtotal = widget.total;
                final discount = widget.discount;
                final deliveryFee = deliveryOpt['price'] as double;
                final total = subtotal - discount + deliveryFee;

                final orderData = {
                  'customerName': customerName,
                  'customerEmail': customerEmail,
                  'loginProvider': loginProvider,
                  'items': state.cartItems.map((item) => {
                    'productName': item.product.name,
                    'size': item.selectedSize,
                    'color': item.selectedColor,
                    'quantity': item.quantity,
                    'price': item.product.price,
                    'imageUrl': item.product.imageUrl,
                    'brand': item.product.brand,
                  }).toList(),
                  'shippingAddress': addr,
                  'paymentMethod': cardStr,
                  'delivery': deliveryData,
                  'subtotal': subtotal,
                  'discount': discount,
                  'promoCode': widget.promoCode ?? '',
                  'totalAmount': total,
                };

                showDialog(context: context, barrierDismissible: false, builder: (_) => const Center(child: CircularProgressIndicator()));

                final success = await OrderService.submitOrder(orderData);

                if (context.mounted) Navigator.pop(context);

                if (success) {
                  state.clearCart();
                  if (context.mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const SuccessScreen()),
                    );
                  }
                } else {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Failed to place order. Please check your connection and try again.')),
                    );
                  }
                }
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      ),
    );
  }

  Widget _summaryRow(String label, String value,
      {bool bold = false, Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  color: bold ? AppTheme.black : AppTheme.greyText,
                  fontWeight:
                      bold ? FontWeight.w700 : FontWeight.normal)),
          Text(value,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.w700 : FontWeight.normal,
                  fontSize: bold ? 16 : 14,
                  color: valueColor ?? (bold ? AppTheme.black : AppTheme.black))),
        ],
      ),
    );
  }
}

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  late final int _variant;

  @override
  void initState() {
    super.initState();
    _variant = Random().nextInt(2); // 0 or 1
  }

  @override
  Widget build(BuildContext context) {
    if (_variant == 0) {
      return Scaffold(
        backgroundColor: const Color(0xFFFFC107),
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const Text('Success!',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.black)),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'Your order will be delivered soon.\nThank you for choosing our app!',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black87, height: 1.5, fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: 250,
                child: RedButton(
                  text: 'Continue shopping',
                  onPressed: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const MainScreen()),
                      (route) => false),
                ),
              ),
              const Spacer(),
              Image.asset(
                'assets/images/success_woman.png',
                fit: BoxFit.contain,
                height: MediaQuery.of(context).size.height * 0.45,
                alignment: Alignment.bottomCenter,
              ),
            ],
          ),
        ),
      );
    } else {
      return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/shopping_bags.png',
                        fit: BoxFit.contain,
                        height: MediaQuery.of(context).size.height * 0.35,
                      ),
                      const SizedBox(height: 32),
                      const Text('Success!',
                          style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.black)),
                      const SizedBox(height: 16),
                      const Text(
                        'Your order will be delivered soon.\nThank you for choosing our app!',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppTheme.greyText, height: 1.5, fontSize: 16),
                      ),
                      const SizedBox(height: 100), // padding for absolute button
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 32,
                left: 32,
                right: 32,
                child: RedButton(
                  text: 'CONTINUE SHOPPING',
                  onPressed: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const MainScreen()),
                      (route) => false),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
