import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';

class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Plans')),
      backgroundColor: const Color(0xFFF4F5F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: state.plans.map((plan) => _planCard(context, plan)).toList(),
        ),
      ),
    );
  }

  Widget _planCard(BuildContext context, PlanModel plan) {
    final isPopular = plan.badge == 'Popular';
    final isCurrent = plan.isCurrentPlan;
    final isBusiness = plan.badge == 'Enterprise';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        gradient: isPopular
            ? const LinearGradient(
                colors: [Color(0xFF0052CC), Color(0xFF00B8D9)],
                begin: Alignment.topLeft, end: Alignment.bottomRight)
            : null,
        color: isPopular ? null : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isCurrent
            ? Border.all(color: const Color(0xFF0052CC), width: 2)
            : null,
        boxShadow: [BoxShadow(
          color: isPopular
              ? const Color(0xFF0052CC).withOpacity(0.3)
              : Colors.black.withOpacity(0.06),
          blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (plan.badge.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(bottom: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: isPopular
                          ? Colors.white24
                          : isBusiness ? const Color(0xFFFFFAE6) : const Color(0xFFE6F0FF),
                      borderRadius: BorderRadius.circular(20)),
                    child: Text(isCurrent ? '★ CURRENT' : plan.badge.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10, fontWeight: FontWeight.w800,
                        color: isPopular ? Colors.white
                            : isBusiness ? const Color(0xFF974F0C) : const Color(0xFF0052CC))),
                  ),
                Text(plan.name, style: TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w800,
                  color: isPopular ? Colors.white : const Color(0xFF172B4D))),
                Text(plan.speed, style: TextStyle(
                  fontSize: 12,
                  color: isPopular ? Colors.white70 : const Color(0xFF6B778C))),
              ]),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text('NPR ${plan.priceNPR.toInt()}', style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w900,
                  color: isPopular ? Colors.white : const Color(0xFF172B4D))),
                Text('/month', style: TextStyle(
                  fontSize: 12,
                  color: isPopular ? Colors.white70 : const Color(0xFF6B778C))),
              ]),
            ],
          ),
          const SizedBox(height: 14),
          Divider(color: isPopular ? Colors.white30 : const Color(0xFFDFE1E6)),
          const SizedBox(height: 10),
          _feature(isPopular, Icons.speed, '${plan.speed} symmetric'),
          _feature(isPopular, Icons.data_usage,
            plan.dataGB == -1 ? 'Unlimited Data' : '${plan.dataGB} GB / month'),
          _feature(isPopular, Icons.router_outlined,
            plan.staticIP ? 'Static IP included' : 'No Static IP',
            enabled: plan.staticIP),
          if (isBusiness) _feature(isPopular, Icons.support_agent,
            'Dedicated Account Manager'),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: isCurrent
                ? Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3FCEF),
                      borderRadius: BorderRadius.circular(10)),
                    child: const Center(child: Text('Current Plan',
                      style: TextStyle(color: Color(0xFF006644),
                          fontWeight: FontWeight.w700))))
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isPopular ? Colors.white : const Color(0xFF0052CC),
                      foregroundColor: isPopular ? const Color(0xFF0052CC) : Colors.white,
                    ),
                    onPressed: () => _confirmUpgrade(context, plan),
                    child: Text(plan.priceNPR < 1499 ? 'Downgrade' : 'Upgrade')),
          ),
        ]),
      ),
    );
  }

  Widget _feature(bool isPopular, IconData icon, String text, {bool enabled = true}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(children: [
        Icon(enabled ? Icons.check_circle : Icons.cancel_outlined,
          size: 16,
          color: !enabled
              ? (isPopular ? Colors.white38 : const Color(0xFFDFE1E6))
              : (isPopular ? Colors.white70 : const Color(0xFF36B37E))),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(
          fontSize: 13,
          color: isPopular ? Colors.white : const Color(0xFF172B4D),
          decoration: !enabled ? TextDecoration.lineThrough : null,
          decorationColor: const Color(0xFF6B778C))),
      ]),
    );

  void _confirmUpgrade(BuildContext context, PlanModel plan) {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text('Switch to ${plan.name}?'),
      content: Text(
        'Price: NPR ${plan.priceNPR.toInt()}/month\n'
        'Speed: ${plan.speed}\n'
        'Data: ${plan.dataGB == -1 ? 'Unlimited' : '${plan.dataGB} GB'}\n\n'
        'Change takes effect from next billing cycle.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context),
          child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text('Plan changed to ${plan.name}!'),
              backgroundColor: const Color(0xFF36B37E)));
          },
          child: const Text('Confirm')),
      ],
    ));
  }
}
