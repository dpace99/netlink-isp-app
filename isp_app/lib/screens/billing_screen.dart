import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';

class BillingScreen extends StatelessWidget {
  const BillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Billing')),
      backgroundColor: const Color(0xFFF4F5F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(children: [
          // Current bill
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Current Bill', style: TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF172B4D))),
                const SizedBox(height: 12),
                _billRow('Fiber Pro 100 Plan', 'NPR 1,499'),
                _billRow('Router Rental', 'NPR 0'),
                _billRow('Taxes & Fees', 'NPR 225'),
                const Padding(padding: EdgeInsets.symmetric(vertical: 8),
                  child: Divider()),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('Total Due', style: TextStyle(
                      fontWeight: FontWeight.w800, fontSize: 15)),
                  const Text('NPR 1,724', style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF0052CC))),
                ]),
                const SizedBox(height: 6),
                const Row(children: [
                  Icon(Icons.calendar_today_outlined, size: 13, color: Color(0xFFFFAB00)),
                  SizedBox(width: 4),
                  Text('Due Jun 15, 2026', style: TextStyle(
                      fontSize: 12, color: Color(0xFFFFAB00), fontWeight: FontWeight.w600)),
                ]),
              ]),
            ),
          ),
          const SizedBox(height: 12),

          // Payment method
          const Align(alignment: Alignment.centerLeft,
            child: Padding(padding: EdgeInsets.only(left: 4, bottom: 8),
              child: Text('Payment Method', style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w700,
                  color: Color(0xFF6B778C), letterSpacing: 0.8)))),

          _payMethod(context, state, 'esewa', '💚', 'eSewa', 'Linked account'),
          _payMethod(context, state, 'khalti', '💜', 'Khalti', 'Linked account'),
          _payMethod(context, state, 'card', '💳', 'Visa •••• 4231', 'Expires 09/27'),
          _payMethod(context, state, 'bank', '🏦', 'Bank Transfer', 'NABIL Bank'),

          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity, height: 52,
            child: ElevatedButton.icon(
              onPressed: () => _confirmPayment(context, state),
              icon: const Icon(Icons.credit_card),
              label: const Text('Pay NPR 1,724'),
            ),
          ),
          const SizedBox(height: 20),

          const Align(alignment: Alignment.centerLeft,
            child: Padding(padding: EdgeInsets.only(left: 4, bottom: 8),
              child: Text('Payment History', style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w700,
                  color: Color(0xFF6B778C), letterSpacing: 0.8)))),

          Card(
            child: Column(
              children: state.bills.map((b) => Column(children: [
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE3FCEF),
                    child: Icon(Icons.check_circle_outline,
                        color: Color(0xFF006644), size: 20)),
                  title: Text(b.date, style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600)),
                  subtitle: Text('${b.method} · ${b.invoiceNo}',
                    style: const TextStyle(fontSize: 11)),
                  trailing: Column(mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text('NPR ${b.amount.toInt()}',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE3FCEF),
                        borderRadius: BorderRadius.circular(8)),
                      child: const Text('Paid', style: TextStyle(
                          fontSize: 10, color: Color(0xFF006644),
                          fontWeight: FontWeight.w700)),
                    ),
                  ]),
                ),
                if (b != state.bills.last) const Divider(height: 1),
              ])).toList(),
            ),
          ),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }

  Widget _billRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF6B778C))),
      Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
    ]),
  );

  Widget _payMethod(BuildContext context, AppState state,
      String key, String emoji, String name, String sub) {
    final selected = state.selectedPaymentMethod == key;
    return GestureDetector(
      onTap: () => state.setPaymentMethod(key),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? const Color(0xFF0052CC) : const Color(0xFFDFE1E6),
            width: selected ? 2 : 1),
        ),
        child: Row(children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            Text(sub, style: const TextStyle(fontSize: 11, color: Color(0xFF6B778C))),
          ])),
          if (selected) const Icon(Icons.check_circle, color: Color(0xFF0052CC), size: 20),
        ]),
      ),
    );
  }

  void _confirmPayment(BuildContext context, AppState state) {
    final methods = {'esewa': 'eSewa', 'khalti': 'Khalti',
        'card': 'Visa ••••4231', 'bank': 'Bank Transfer'};
    showDialog(context: context, builder: (_) => AlertDialog(
      title: const Text('Confirm Payment'),
      content: Text(
        'Pay NPR 1,724 via ${methods[state.selectedPaymentMethod]}?\n\n'
        'Invoice: INV-2026-048\nPlan: Fiber Pro 100'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context),
          child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('✅ Payment successful! Transaction confirmed.'),
              backgroundColor: Color(0xFF36B37E)));
          },
          child: const Text('Pay Now')),
      ],
    ));
  }
}
