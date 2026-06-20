import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';
import 'payment_screen.dart';
import 'reviews_screen.dart';
import '../services/backend_monitor.dart';
import '../services/auth_service.dart';
import '../services/order_service.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;
    final String rawName = user?['name']?.toString() ?? '';
    final String userName = rawName.isNotEmpty ? rawName : 'User';
    
    final String rawEmail = user?['email']?.toString() ?? '';
    final String userEmail = rawEmail.isNotEmpty ? rawEmail : 'user@example.com';
    
    final String rawAvatar = user?['avatar_url']?.toString() ?? '';
    final String avatarUrl = rawAvatar.isNotEmpty 
        ? rawAvatar 
        : 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100';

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
                  const Text('My profile',
                      style: TextStyle(
                          fontSize: 28, fontWeight: FontWeight.w800)),
                  IconButton(
                      icon: const Icon(Icons.search), onPressed: () {}),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppTheme.grey,
                    backgroundImage: NetworkImage(avatarUrl),
                    onBackgroundImageError: (_, _) {},
                    child: null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(userName,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w700),
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text(userEmail,
                            style: const TextStyle(
                                color: AppTheme.greyText, fontSize: 13),
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  _tile(context, 'My orders', 'Already have 12 orders',
                      Icons.shopping_bag_outlined, () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const MyOrdersScreen()));
                  }),
                  _tile(context, 'Shipping addresses', '3 addresses',
                      Icons.location_on_outlined, () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const ShippingAddressScreen()));
                  }),
                  _tile(context, 'Payment methods', 'Visa  **34',
                      Icons.credit_card_outlined, () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const PaymentMethodsScreen()));
                  }),
                  _tile(context, 'Promocodes', 'You have special promocodes',
                      Icons.local_offer_outlined, () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const PromocodesScreen()));
                  }),
                  _tile(context, 'My reviews', 'Reviews for 4 items',
                      Icons.star_border, () {
                    if (AppData.products.isNotEmpty) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => ReviewsScreen(product: AppData.products[0])));
                    }
                  }),
                  _tile(
                      context,
                      'Settings',
                      'Notifications, password',
                      Icons.settings_outlined, () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const SettingsScreen()));
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _tile(BuildContext context, String title, String subtitle,
      IconData icon, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: AppTheme.black, size: 22),
          title: Text(title,
              style: const TextStyle(fontWeight: FontWeight.w500)),
          subtitle: Text(subtitle,
              style: const TextStyle(color: AppTheme.greyText, fontSize: 12)),
          trailing: const Icon(Icons.chevron_right, color: AppTheme.greyText),
          onTap: onTap,
        ),
      ],
    );
  }
}

class PromocodesScreen extends StatelessWidget {
  const PromocodesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Promocodes'),
      ),
      body: BackendAwareBody(
        child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Your special promo codes',
              style: TextStyle(color: AppTheme.greyText, fontSize: 13)),
          const SizedBox(height: 16),
          ...AppData.promoCodes.map((p) => _promoCard(context, p)),
        ],
      ),
      ),
    );
  }

  Widget _promoCard(BuildContext context, PromoCode p) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.greyBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: p.color,
              borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(7)),
              image: p.imageUrl != null
                  ? DecorationImage(
                      image: NetworkImage(p.imageUrl!),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                          Colors.black.withValues(alpha: 0.3),
                          BlendMode.darken),
                    )
                  : null,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(p.discount.split('\n').first,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 28,
                          height: 1.1)),
                  if (p.discount.split('\n').length > 1)
                    Text(p.discount.split('\n').last,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.title,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(p.code,
                      style: TextStyle(
                          color: p.color,
                          fontSize: 13,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 2),
                  Text(p.validity,
                      style: const TextStyle(
                          color: AppTheme.greyText, fontSize: 12)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Code "${p.code}" copied!'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              child: const Icon(Icons.copy, color: AppTheme.greyText, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  int _tab = 0;
  final _tabs = ['Delivered', 'Processing', 'Cancelled'];
  List<Order> _allOrders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    final email = AuthService.currentUser?['email']?.toString() ?? 'tuan@gmail.com';
    final orders = await OrderService.fetchMyOrders(email);
    if (mounted) {
      setState(() {
        _allOrders = orders;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredOrders = _allOrders.where((o) {
      if (_tab == 0) return o.status == 'Delivered';
      if (_tab == 1) return o.status == 'Processing';
      if (_tab == 2) return o.status == 'Cancelled';
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('My Orders'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {})
        ],
      ),
      body: BackendAwareBody(
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: _tabs.asMap().entries.map((e) {
                final selected = e.key == _tab;
                return GestureDetector(
                  onTap: () => setState(() => _tab = e.key),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected ? AppTheme.black : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: selected
                              ? AppTheme.black
                              : AppTheme.greyBorder),
                    ),
                    child: Text(
                      e.value,
                      style: TextStyle(
                        color: selected ? Colors.white : AppTheme.greyText,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.normal,
                        fontSize: 13,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: _isLoading 
              ? const Center(child: CircularProgressIndicator())
              : filteredOrders.isEmpty
                  ? const Center(child: Text("No orders found", style: TextStyle(color: AppTheme.greyText)))
                  : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredOrders.length,
              itemBuilder: (context, i) {
                final order = filteredOrders[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.greyBorder),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Order #${order.orderNumber.length > 8 ? order.orderNumber.substring(0, 8).toUpperCase() : order.orderNumber}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600)),
                          Text(order.date,
                              style: const TextStyle(
                                  color: AppTheme.greyText, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text('Tracking number: ${order.trackingNumber}',
                          style: const TextStyle(
                              color: AppTheme.greyText, fontSize: 12)),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Quantity: ${order.quantity}',
                              style: const TextStyle(
                                  color: AppTheme.greyText, fontSize: 12)),
                          Text(
                              'Total Amount: \$${order.totalAmount.toInt()}',
                              style: const TextStyle(
                                  color: AppTheme.greyText, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          OutlinedButton(
                            onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        OrderDetailScreen(order: order))),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                  color: AppTheme.greyBorder),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 8),
                            ),
                            child: const Text('Details',
                                style: TextStyle(color: AppTheme.black)),
                          ),
                          Text(order.status,
                              style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class OrderDetailScreen extends StatelessWidget {
  final Order order;
  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Order Details'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {})
        ],
      ),
      body: BackendAwareBody(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Order #${order.orderNumber.length > 8 ? order.orderNumber.substring(0, 8).toUpperCase() : order.orderNumber}',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(order.date,
                    style: const TextStyle(
                        color: AppTheme.greyText, fontSize: 12)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Tracking number: ${order.trackingNumber}',
                    style: const TextStyle(
                        color: AppTheme.greyText, fontSize: 12)),
                Text(order.status,
                    style: const TextStyle(
                        color: Colors.green, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 16),
            Text('${order.quantity} items',
                style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            ...order.items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Builder(builder: (context) {
                          final img = item.product.imageUrl;
                          if (img.startsWith('http')) {
                            return CachedNetworkImage(
                              imageUrl: img,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorWidget: (context, url, error) => Container(
                                  width: 80, height: 80, color: AppTheme.grey),
                            );
                          } else {
                            final assetPath = img.startsWith('asset:') ? img.substring(6) : img;
                            return Image.asset(
                              assetPath,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                  width: 80, height: 80, color: AppTheme.grey),
                            );
                          }
                        }),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.product.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                            if (item.product.brand.isNotEmpty)
                              Text(item.product.brand,
                                  style: const TextStyle(
                                      color: AppTheme.greyText,
                                      fontSize: 12)),
                            Text('Color: ${item.selectedColor}  Size: ${item.selectedSize}',
                                style: const TextStyle(
                                    color: AppTheme.greyText,
                                    fontSize: 12)),
                            Text('Units: ${item.quantity}',
                                style: const TextStyle(
                                    color: AppTheme.greyText,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                      Text('\$${item.product.price.toInt()}',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                )),
            const SizedBox(height: 16),
            const Text('Order information',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            const SizedBox(height: 10),
            _infoRow('Shipping Address:', order.shippingAddress),
            _paymentRow('Payment method:', order.paymentMethod),
            _infoRow('Delivery method:', order.deliveryMethod),
            _infoRow('Discount:', '${order.discountAmount.toInt()}%, ${order.promoCode.isNotEmpty ? order.promoCode : 'Personal promo code'}'),
            _infoRow('Total Amount:', '\$${order.totalAmount.toInt()}', bold: true),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      side: const BorderSide(color: Colors.black, width: 1.0),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24)),
                    ),
                    child: const Text('Reorder',
                        style: TextStyle(color: AppTheme.black)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const WriteReviewScreen())),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                    child: const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('Leave feedback'),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      ),
    );
  }

  Widget _infoRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(label,
                style: const TextStyle(
                    color: AppTheme.greyText, fontSize: 13)),
          ),
          Expanded(
            child: Text(value,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight:
                        bold ? FontWeight.w700 : FontWeight.normal)),
          ),
        ],
      ),
    );
  }

  Widget _paymentRow(String label, String value) {
    String logoAsset = 'assets/images/mc.png'; // default
    if (value.toLowerCase().contains('visa')) {
      logoAsset = 'assets/images/visa.png';
    } else if (value.toLowerCase().contains('mastercard')) {
      logoAsset = 'assets/images/mc.png';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(label,
                style: const TextStyle(
                    color: AppTheme.greyText, fontSize: 13)),
          ),
          Expanded(
            child: Row(
              children: [
                Image.asset(logoAsset, width: 32, height: 24, fit: BoxFit.contain),
                const SizedBox(width: 8),
                Text(value, style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _nameCtrl = TextEditingController();
  final _dobCtrl = TextEditingController(text: '12/08/2005');
  final _passCtrl = TextEditingController(text: '**************');

  bool _sales = true;
  bool _newArrivals = false;
  bool _deliveryChanges = false;

  @override
  void initState() {
    super.initState();
    final user = AuthService.currentUser;
    if (user != null && user['name'] != null) {
      _nameCtrl.text = user['name'].toString();
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _dobCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9F9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
              icon: const Icon(Icons.search, color: Colors.black),
              onPressed: () {})
        ],
      ),
      body: BackendAwareBody(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text('Settings',
                  style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      color: Colors.black)),
              const SizedBox(height: 24),
              const Text('Personal Information',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              _buildTextField('Full name', _nameCtrl),
              const SizedBox(height: 16),
              _buildTextField('Date of Birth', _dobCtrl),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Password',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  GestureDetector(
                    onTap: () => _showPasswordChange(context),
                    child: const Text('Change',
                        style:
                            TextStyle(color: AppTheme.greyText, fontSize: 14)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTextField('Password', _passCtrl, obscureText: true),
              const SizedBox(height: 32),
              const Text('Notifications',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              _buildSwitch('Sales', _sales, (v) => setState(() => _sales = v)),
              _buildSwitch('New arrivals', _newArrivals,
                  (v) => setState(() => _newArrivals = v)),
              _buildSwitch('Delivery status changes', _deliveryChanges,
                  (v) => setState(() => _deliveryChanges = v)),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool obscureText = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: AppTheme.greyText, fontSize: 14),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildSwitch(String title, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: Colors.green,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: AppTheme.greyBorder,
          ),
        ],
      ),
    );
  }

  void _showPasswordChange(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                    color: AppTheme.greyBorder,
                    borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            const Text('Password Change',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 20),
            _buildTextField('Old Password', TextEditingController(), obscureText: true),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text('Forgot Password?',
                    style: TextStyle(color: AppTheme.greyText, fontSize: 12)),
              ),
            ),
            _buildTextField('New Password', TextEditingController(), obscureText: true),
            const SizedBox(height: 16),
            _buildTextField('Repeat New Password', TextEditingController(), obscureText: true),
            const SizedBox(height: 32),
            RedButton(
              text: 'SAVE PASSWORD',
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Password changed!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _nameCtrl =
      TextEditingController(text: 'Matilda Brown');
  final _dobCtrl =
      TextEditingController(text: '12/12/1989');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Personal Information'),
      ),
      body: BackendAwareBody(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 48,
                    backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200'),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        color: AppTheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.camera_alt,
                          size: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text('Personal Information',
                style:
                    TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                  labelText: 'Full name',
                  floatingLabelBehavior: FloatingLabelBehavior.always),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _dobCtrl,
              decoration: const InputDecoration(
                labelText: 'Date of birth',
                floatingLabelBehavior: FloatingLabelBehavior.always,
                suffixIcon:
                    Icon(Icons.calendar_today_outlined, size: 18),
              ),
              readOnly: true,
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: DateTime(1989, 12, 12),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                  builder: (ctx, child) => Theme(
                    data: Theme.of(ctx).copyWith(
                      colorScheme: const ColorScheme.light(
                          primary: AppTheme.primary),
                    ),
                    child: child!,
                  ),
                );
                if (d != null) {
                  _dobCtrl.text =
                      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
                }
              },
            ),
            const SizedBox(height: 32),
            RedButton(
              text: 'SAVE CHANGES',
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile updated!')),
                );
              },
            ),
          ],
        ),
      ),
      ),
    );
  }
}

