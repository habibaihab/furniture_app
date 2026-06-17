import 'package:flutter/material.dart';
import 'package:furniture_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';

class CheckOut extends StatefulWidget {
  const CheckOut({super.key, required this.selectedItems});
  final List<ProductModel> selectedItems;

  @override
  State<CheckOut> createState() => _CheckOutState();
}

class _CheckOutState extends State<CheckOut> {
  static const _green = Color(0xff2E5D45);
  static const _greenLight = Color(0xffEAF3EE);

  String address = "";
  String phone = "";
  String paymentMethod = "Cash";

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: const Color(0xffF7F6F2),
      appBar: AppBar(
        backgroundColor: const Color(0xffF7F6F2),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black.withOpacity(0.1)),
            ),
            child: const Icon(Icons.arrow_back_ios_new,
                color: _green, size: 16),
          ),
        ),
        title: const Text(
          "Checkout",
          style: TextStyle(
            color: _green,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            _SummaryCard(
              itemCount: widget.selectedItems.length,
              total: cartProvider.totalAmount,
            ),

            const SizedBox(height: 14),
            _SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle(Icons.location_on_outlined, "Delivery details"),
                  const SizedBox(height: 14),
                  _InputField(
                    icon: Icons.home_outlined,
                    hint: "Enter delivery address",
                    onChanged: (v) => address = v,
                  ),
                  const SizedBox(height: 10),
                  _InputField(
                    icon: Icons.phone_outlined,
                    hint: "Phone number",
                    keyboardType: TextInputType.phone,
                    onChanged: (v) => phone = v,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            _SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle(Icons.credit_card_outlined, "Payment method"),
                  const SizedBox(height: 14),
                  _PaymentOption(
                    label: "Cash on delivery",
                    icon: Icons.payments_outlined,
                    value: "Cash",
                    groupValue: paymentMethod,
                    onTap: () => setState(() => paymentMethod = "Cash"),
                  ),
                  const SizedBox(height: 8),
                  _PaymentOption(
                    label: "Visa / Card",
                    icon: Icons.credit_card_outlined,
                    value: "Visa",
                    groupValue: paymentMethod,
                    onTap: () => setState(() => paymentMethod = "Visa"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            if (widget.selectedItems.length == 1)
              _ItemCard(
                product: widget.selectedItems.first,
                qty: context.read<CartProvider>().getQty(widget.selectedItems.first),
              ),

            const SizedBox(height: 20),

            GestureDetector(
              onTap: () => _successDialog(widget.selectedItems),
              child: Container(
                width: double.infinity,
                height: 58,
                decoration: BoxDecoration(
                  color: _green,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check, color: Colors.white, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      "Confirm Order · ₹ ${cartProvider.totalAmount}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: _green),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xff1C1C1C),
          ),
        ),
      ],
    );
  }

  void _successDialog(List<ProductModel>selectedItems) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Order Placed 🎉",
            style: TextStyle(fontWeight: FontWeight.w500)),
        content:
        const Text("Your order has been placed successfully."),
        actions: [
          TextButton(
            onPressed: () {
              final cartProvider = context.read<CartProvider>();
              cartProvider.clearSelectedItems(selectedItems);
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child:
            const Text("OK", style: TextStyle(color: _green)),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.itemCount, required this.total});
  final int itemCount;
  final dynamic total;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xff2E5D45),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "ORDER SUMMARY",
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 1.1,
              color: Colors.white.withOpacity(0.65),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$itemCount items",
                    style: TextStyle(
                        fontSize: 13, color: Colors.white.withOpacity(0.7)),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "₹ $total",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.shopping_bag_outlined,
                          color: Colors.white, size: 15),
                      SizedBox(width: 5),
                      Text("View cart",
                          style: TextStyle(color: Colors.white, fontSize: 13)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(0.07), width: 0.5),
      ),
      child: child,
    );
  }
}

class _InputField extends StatelessWidget {
  const _InputField({
    required this.icon,
    required this.hint,
    this.keyboardType,
    required this.onChanged,
  });
  final IconData icon;
  final String hint;
  final TextInputType? keyboardType;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border:
        Border.all(color: Colors.black.withOpacity(0.12), width: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        keyboardType: keyboardType,
        onChanged: onChanged,
        style: const TextStyle(fontSize: 14, color: Color(0xff1C1C1C)),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 14, color: Color(0xffAAAAAA)),
          prefixIcon: Icon(icon, size: 18, color: const Color(0xffAAAAAA)),
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  const _PaymentOption({
    required this.label,
    required this.icon,
    required this.value,
    required this.groupValue,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final String value;
  final String groupValue;
  final VoidCallback onTap;

  static const _green = Color(0xff2E5D45);
  static const _greenLight = Color(0xffEAF3EE);

  @override
  Widget build(BuildContext context) {
    final selected = value == groupValue;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        decoration: BoxDecoration(
          color: selected ? _greenLight : const Color(0xffFAFAFA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? _green : Colors.black.withOpacity(0.1),
            width: selected ? 1.5 : 0.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon,
                    size: 20,
                    color: selected ? _green : const Color(0xff888888)),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                    selected ? FontWeight.w500 : FontWeight.normal,
                    color: selected
                        ? const Color(0xff1C3D2A)
                        : const Color(0xff444444),
                  ),
                ),
              ],
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? _green : Colors.transparent,
                border: Border.all(
                  color: selected ? _green : const Color(0xffCCCCCC),
                  width: 1.5,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, size: 11, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({required this.product, required this.qty});
  final ProductModel product;
  final int qty;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(0.07), width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xffEAF3EE),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.chair_outlined,
                color: Color(0xff2E5D45), size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff1C1C1C),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Qty: $qty · ₹ ${product.price}",
                  style: const TextStyle(
                      fontSize: 12, color: Color(0xff888888)),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right,
              color: Color(0xffCCCCCC), size: 20),
        ],
      ),
    );
  }
}