import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/backend_monitor.dart';
import '../services/auth_service.dart';
import '../state/app_state.dart';

class PaymentMethodsScreen extends StatefulWidget {
  final int selectedIndex;
  final void Function(int)? onSelect;

  const PaymentMethodsScreen({
    super.key,
    this.selectedIndex = 0,
    this.onSelect,
  });

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text.replaceAll(' ', '');
    if (newValue.selection.baseOffset == 0) return newValue;

    var buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      var nonZeroIndex = i + 1;
      if (nonZeroIndex % 4 == 0 && nonZeroIndex != text.length) {
        buffer.write(' ');
      }
    }
    var string = buffer.toString();
    return newValue.copyWith(
        text: string,
        selection: TextSelection.collapsed(offset: string.length));
  }
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  late int _defaultCard;

  List<Map<String, dynamic>> get _cards => AppState().paymentCards;

  @override
  void initState() {
    super.initState();
    _defaultCard = widget.selectedIndex;
    final userName = AuthService.currentUser?['name']?.toString() ?? 'Jennyfer Doe';
    AppState().initCards(userName);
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
        title: const Text('Payment methods'),
      ),
      body: BackendAwareBody(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Your payment cards',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            ...List.generate(_cards.length, (i) {
              final c = _cards[i];
              return Column(
                children: [
                  _buildCard(
                    index: i,
                    color: c['color'] as Color,
                    number: c['number'] as String,
                    holder: c['holder'] as String,
                    expiry: c['expiry'] as String,
                    isVisa: c['isVisa'] as bool,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Checkbox(
                        value: _defaultCard == i,
                        onChanged: (v) {
                          setState(() => _defaultCard = i);
                          widget.onSelect?.call(i);
                        },
                        activeColor: AppTheme.primary,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                      ),
                      const Text('Use as default payment method',
                          style: TextStyle(fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              );
            }),
          ],
        ),
      ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCard(context),
        backgroundColor: AppTheme.black,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildCard({
    required int index,
    required Color color,
    required String number,
    required String holder,
    required String expiry,
    required bool isVisa,
  }) {
    final isSelected = _defaultCard == index;
    return GestureDetector(
      onTap: () {
        setState(() => _defaultCard = index);
        widget.onSelect?.call(index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 160,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                      color: AppTheme.primary.withValues(alpha:0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4))
                ]
              : [
                  BoxShadow(
                      color: Colors.black.withValues(alpha:0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 2))
                ],
          border: isSelected
              ? Border.all(color: AppTheme.primary, width: 2)
              : null,
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.credit_card,
                    color: Colors.white.withValues(alpha:0.8)),
                Image.asset(
                  isVisa
                      ? 'assets/images/visa.png'
                      : 'assets/images/mc.png',
                  width: 56,
                  height: 36,
                  fit: BoxFit.contain,
                ),
              ],
            ),
            Text('* * * *   * * * *   * * * *   $number',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w500)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Card Holder Name',
                        style:
                            TextStyle(color: Colors.white54, fontSize: 10)),
                    Text(holder,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 13)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('Expiry Date',
                        style:
                            TextStyle(color: Colors.white54, fontSize: 10)),
                    Text(expiry,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddCard(BuildContext context) {
    final nameCtrl = TextEditingController();
    final numberCtrl = TextEditingController();
    final expiryCtrl = TextEditingController();
    final cvvCtrl = TextEditingController();
    bool setDefault = false;
    bool isNewCardVisa = false;

    Widget buildTextField({
      required String label,
      String? hint,
      required TextEditingController ctrl,
      Widget? suffixIcon,
      TextInputType? keyboardType,
      List<TextInputFormatter>? formatters,
      bool obscure = false,
    }) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha:0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: TextField(
          controller: ctrl,
          obscureText: obscure,
          keyboardType: keyboardType,
          inputFormatters: formatters,
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            suffixIcon: suffixIcon,
          ),
        ),
      );
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                        color: AppTheme.greyBorder,
                        borderRadius: BorderRadius.circular(2))),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text('Add new card',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(height: 20),
              buildTextField(
                label: 'Name on card',
                ctrl: nameCtrl,
              ),
              const SizedBox(height: 12),
              buildTextField(
                label: 'Card number',
                hint: '5546 8205 3693 3947',
                ctrl: numberCtrl,
                keyboardType: TextInputType.number,
                formatters: [
                  CardNumberFormatter(),
                  LengthLimitingTextInputFormatter(19),
                ],
                suffixIcon: GestureDetector(
                  onTap: () => setSheet(() => isNewCardVisa = !isNewCardVisa),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                      isNewCardVisa ? 'assets/images/visa.png' : 'assets/images/mc.png',
                      width: 32,
                      height: 20,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              buildTextField(
                label: 'Expire Date',
                hint: '05/23',
                ctrl: expiryCtrl,
                keyboardType: TextInputType.datetime,
                formatters: [LengthLimitingTextInputFormatter(5)],
              ),
              const SizedBox(height: 12),
              buildTextField(
                label: 'CVV',
                hint: '567',
                ctrl: cvvCtrl,
                obscure: true,
                keyboardType: TextInputType.number,
                formatters: [LengthLimitingTextInputFormatter(3)],
                suffixIcon: IconButton(
                  icon: const Icon(Icons.help_outline, size: 18),
                  onPressed: () {},
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Checkbox(
                    value: setDefault,
                    onChanged: (v) => setSheet(() => setDefault = v!),
                    activeColor: AppTheme.primary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4)),
                  ),
                  const Text('Set as default payment method',
                      style: TextStyle(fontSize: 13)),
                ],
              ),
              const SizedBox(height: 8),
              RedButton(
                text: 'ADD CARD',
                onPressed: () {
                  final cleanNum = numberCtrl.text.replaceAll(' ', '');
                  if (cleanNum.length != 16) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Vui lòng nhập đúng 16 số thẻ!'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }
                  if (cvvCtrl.text.length != 3) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('CVV phải có đúng 3 số!'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  final last4 = cleanNum.substring(cleanNum.length - 4);
                  
                  final newCard = {
                    'number': last4,
                    'holder': nameCtrl.text.isEmpty ? 'New User' : nameCtrl.text,
                    'expiry': expiryCtrl.text.isEmpty ? '12/25' : expiryCtrl.text,
                    'isVisa': isNewCardVisa,
                    'color': const Color(0xFF2D2D2D),
                  };
                  
                  setState(() {
                    _cards.add(newCard);
                    if (setDefault) {
                      _defaultCard = _cards.length - 1;
                      widget.onSelect?.call(_defaultCard);
                    }
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Card added!')),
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

class ShippingAddressScreen extends StatefulWidget {
  final int selectedIndex;
  final void Function(int)? onSelect;

  const ShippingAddressScreen({
    super.key,
    this.selectedIndex = 0,
    this.onSelect,
  });

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  late int _selectedAddress;
  List<Map<String, String>> get _addresses {
    final userName = AuthService.currentUser?['name']?.toString() ?? 'User';
    AppState().initAddresses(userName);
    return AppState().shippingAddresses;
  }

  @override
  void initState() {
    super.initState();
    _selectedAddress = widget.selectedIndex;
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
        title: const Text('Shipping Addresses'),
      ),
      body: BackendAwareBody(
        child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _addresses.length,
        itemBuilder: (context, i) {
          final addr = _addresses[i];
          final isSelected = i == _selectedAddress;
          return GestureDetector(
            onTap: () {
              setState(() => _selectedAddress = i);
              widget.onSelect?.call(i);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                border: Border.all(
                    color: isSelected ? AppTheme.primary : AppTheme.greyBorder,
                    width: isSelected ? 1.5 : 1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(addr['name']!,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      TextButton(
                        onPressed: () async {
                          await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => AddShippingAddressScreen(
                                        existing: addr,
                                        index: i,
                                      )));
                          setState(() {});
                        },
                        child: const Text('Edit',
                            style: TextStyle(color: AppTheme.primary)),
                      ),
                    ],
                  ),
                  Text(addr['address']!,
                      style: const TextStyle(
                          color: AppTheme.greyText, fontSize: 13)),
                  Text([addr['city'], addr['region'], addr['zip'], addr['country']]
                          .where((e) => e != null && e!.trim().isNotEmpty)
                          .join(', '),
                      style: const TextStyle(
                          color: AppTheme.greyText, fontSize: 13)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Checkbox(
                        value: isSelected,
                        onChanged: (v) {
                          setState(() => _selectedAddress = i);
                          widget.onSelect?.call(i);
                        },
                        activeColor: AppTheme.primary,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                      ),
                      const Text('Use as the shipping address',
                          style: TextStyle(fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(context,
              MaterialPageRoute(builder: (_) => const AddShippingAddressScreen()));
          setState(() {});
        },
        backgroundColor: AppTheme.black,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class AddShippingAddressScreen extends StatefulWidget {
  final Map<String, String>? existing;
  final int? index;

  const AddShippingAddressScreen({super.key, this.existing, this.index});

  @override
  State<AddShippingAddressScreen> createState() => _AddShippingAddressScreenState();
}

class _AddShippingAddressScreenState extends State<AddShippingAddressScreen> {
  late TextEditingController nameCtrl;
  late TextEditingController addressCtrl;
  late TextEditingController cityCtrl;
  late TextEditingController regionCtrl;
  late TextEditingController zipCtrl;
  late TextEditingController countryCtrl;

  @override
  void initState() {
    super.initState();
    final isNew = widget.existing == null;
    nameCtrl = TextEditingController(text: widget.existing?['name'] ?? (isNew ? '' : AuthService.currentUser?['name']?.toString() ?? 'User'));
    addressCtrl = TextEditingController(text: widget.existing?['address'] ?? '');
    cityCtrl = TextEditingController(text: widget.existing?['city'] ?? '');
    regionCtrl = TextEditingController(text: widget.existing?['region'] ?? (isNew ? '' : 'VietNam'));
    zipCtrl = TextEditingController(text: widget.existing?['zip'] ?? (isNew ? '' : '700000'));
    countryCtrl = TextEditingController(text: widget.existing?['country'] ?? (isNew ? '' : 'VietNam'));
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    addressCtrl.dispose();
    cityCtrl.dispose();
    regionCtrl.dispose();
    zipCtrl.dispose();
    countryCtrl.dispose();
    super.dispose();
  }

  Widget _buildTextField({
    required String label,
    String? hint,
    required TextEditingController ctrl,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    List<TextInputFormatter>? formatters,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: TextField(
        controller: ctrl,
        keyboardType: keyboardType,
        inputFormatters: formatters,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          suffixIcon: suffixIcon,
        ),
      ),
    );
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
        title: Text(widget.existing != null ? 'Edit Address' : 'Adding Shipping Address'),
      ),
      body: BackendAwareBody(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTextField(label: 'Full name', ctrl: nameCtrl),
            const SizedBox(height: 12),
            _buildTextField(label: 'Address', hint: '3 Newbridge Court', ctrl: addressCtrl),
            const SizedBox(height: 12),
            _buildTextField(label: 'City', hint: 'Chino Hills', ctrl: cityCtrl),
            const SizedBox(height: 12),
            _buildTextField(label: 'State/Province/Region', hint: 'California', ctrl: regionCtrl),
            const SizedBox(height: 12),
            _buildTextField(
              label: 'Zip Code (Postal Code)', 
              hint: '91709', 
              ctrl: zipCtrl,
              keyboardType: TextInputType.number,
              formatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(6),
              ],
            ),
            const SizedBox(height: 12),
            _buildTextField(
              label: 'Country',
              hint: 'United States',
              ctrl: countryCtrl,
              suffixIcon: const Icon(Icons.chevron_right, color: AppTheme.greyText),
            ),
            const SizedBox(height: 28),
            RedButton(
              text: 'SAVE ADDRESS',
              onPressed: () {
                final updated = {
                  'name': nameCtrl.text.trim(),
                  'address': addressCtrl.text.trim(),
                  'city': cityCtrl.text.trim(),
                  'region': regionCtrl.text.trim(),
                  'zip': zipCtrl.text.trim(),
                  'country': countryCtrl.text.trim(),
                };
                if (widget.index != null) {
                  AppState().shippingAddresses[widget.index!] = updated;
                } else {
                  AppState().shippingAddresses.add(updated);
                }
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Address saved!')),
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      ),
    );
  }
}
