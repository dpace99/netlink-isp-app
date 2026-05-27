import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});
  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  String _issueType = 'Slow Internet';
  String _priority = 'Normal';
  final _descCtrl = TextEditingController();

  @override
  void dispose() { _descCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Support')),
      backgroundColor: const Color(0xFFF4F5F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE6F0FF),
              borderRadius: BorderRadius.circular(10),
              border: const Border(left: BorderSide(color: Color(0xFF0052CC), width: 3)),
            ),
            child: const Row(children: [
              Icon(Icons.headset_mic_outlined, color: Color(0xFF0052CC), size: 18),
              SizedBox(width: 8),
              Expanded(child: Text(
                'Support 24/7 · Avg wait: 2 min · Tel: 01-555-2023',
                style: TextStyle(fontSize: 12, color: Color(0xFF0052CC)))),
            ]),
          ),
          const SizedBox(height: 14),

          // Raise ticket
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Raise a Ticket', style: TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF172B4D))),
                const SizedBox(height: 14),
                const Text('Issue Type', style: TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF6B778C))),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  value: _issueType,
                  decoration: const InputDecoration(),
                  items: ['Slow Internet', 'No Connection', 'Billing Issue',
                    'Router Problem', 'Upgrade Request', 'Other']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (v) => setState(() => _issueType = v!),
                ),
                const SizedBox(height: 12),
                const Text('Priority', style: TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF6B778C))),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  value: _priority,
                  decoration: const InputDecoration(),
                  items: ['Normal', 'High', 'Critical']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (v) => setState(() => _priority = v!),
                ),
                const SizedBox(height: 12),
                const Text('Description', style: TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF6B778C))),
                const SizedBox(height: 6),
                TextField(
                  controller: _descCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Describe your issue in detail...'),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitTicket,
                    icon: const Icon(Icons.send_outlined),
                    label: const Text('Submit Ticket'),
                  ),
                ),
              ]),
            ),
          ),
          const SizedBox(height: 14),

          // My tickets
          const Text('My Tickets', style: TextStyle(fontSize: 12,
              fontWeight: FontWeight.w700, color: Color(0xFF6B778C), letterSpacing: 0.8)),
          const SizedBox(height: 8),
          Card(
            child: Column(children: state.tickets.map((t) {
              final statusColor = t.status == 'Resolved'
                  ? const Color(0xFF36B37E) : const Color(0xFFFFAB00);
              final bgColor = t.status == 'Resolved'
                  ? const Color(0xFFE3FCEF) : const Color(0xFFFFFAE6);
              return Column(children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: bgColor,
                    child: Icon(
                      t.status == 'Resolved'
                          ? Icons.check_circle_outline
                          : Icons.pending_outlined,
                      color: statusColor, size: 20)),
                  title: Text(t.title, style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600)),
                  subtitle: Text('${t.id} · ${t.date}',
                    style: const TextStyle(fontSize: 11)),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: bgColor, borderRadius: BorderRadius.circular(12)),
                    child: Text(t.status, style: TextStyle(
                      fontSize: 11, fontWeight: FontWeight.w700, color: statusColor)),
                  ),
                ),
                if (t != state.tickets.last) const Divider(height: 1),
              ]);
            }).toList()),
          ),
          const SizedBox(height: 14),

          // Contact options
          const Text('Contact Us', style: TextStyle(fontSize: 12,
              fontWeight: FontWeight.w700, color: Color(0xFF6B778C), letterSpacing: 0.8)),
          const SizedBox(height: 8),
          Card(
            child: Column(children: [
              _contactTile(context, Icons.phone_outlined, const Color(0xFFE3FCEF),
                const Color(0xFF006644), 'Call Support', '01-555-2023 · 24/7',
                () => _showContactDialog(context, 'Calling 01-555-2023...')),
              const Divider(height: 1),
              _contactTile(context, Icons.chat_bubble_outline, const Color(0xFFE6F0FF),
                const Color(0xFF0052CC), 'Live Chat', 'Avg wait: 2 min',
                () => _showContactDialog(context, 'Opening live chat...')),
              const Divider(height: 1),
              _contactTile(context, Icons.message_outlined, const Color(0xFFE3FCEF),
                const Color(0xFF006644), 'WhatsApp', '+977-9851234567',
                () => _showContactDialog(context, 'Opening WhatsApp...')),
              const Divider(height: 1),
              _contactTile(context, Icons.email_outlined, const Color(0xFFE6F0FF),
                const Color(0xFF0052CC), 'Email Support', 'support@netlink.com.np',
                () => _showContactDialog(context, 'Composing email...')),
            ]),
          ),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }

  Widget _contactTile(BuildContext context, IconData icon, Color bgColor,
      Color iconColor, String title, String sub, VoidCallback onTap) =>
    ListTile(
      onTap: onTap,
      leading: CircleAvatar(backgroundColor: bgColor,
        child: Icon(icon, color: iconColor, size: 20)),
      title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      subtitle: Text(sub, style: const TextStyle(fontSize: 11)),
      trailing: const Icon(Icons.chevron_right, color: Color(0xFF6B778C)),
    );

  void _submitTicket() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('✅ Ticket #TKT-2026-0882 submitted! We\'ll respond within 2 hours.'),
      backgroundColor: Color(0xFF36B37E)));
    _descCtrl.clear();
  }

  void _showContactDialog(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
