import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import 'speed_test_screen.dart';
import 'devices_screen.dart';
import 'diagnostics_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final user = state.currentUser;
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0052CC), Color(0xFF00B8D9)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Hello, ${user.name.split(' ')[0]} 👋',
                            style: const TextStyle(color: Colors.white70, fontSize: 13)),
                          const SizedBox(height: 2),
                          const Text('Fiber Pro 100',
                            style: TextStyle(color: Colors.white, fontSize: 20,
                                fontWeight: FontWeight.w800)),
                        ]),
                        GestureDetector(
                          onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const ProfileScreen())),
                          child: CircleAvatar(
                            backgroundColor: Colors.white24,
                            child: Text(user.avatarInitials,
                              style: const TextStyle(color: Colors.white,
                                  fontWeight: FontWeight.w700)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(children: [
                      _badge('● Active', Colors.white24),
                      const SizedBox(width: 6),
                      _badge('100 Mbps', Colors.white24),
                      const SizedBox(width: 6),
                      _badge('Acct: ${user.accountNo}', Colors.white12),
                    ]),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(12),
            sliver: SliverList(delegate: SliverChildListDelegate([
              // Stat Grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10, mainAxisSpacing: 10,
                childAspectRatio: 1.6,
                children: [
                  _statCard('94.2', 'Mbps Down', Icons.download_outlined,
                    const Color(0xFF0052CC), () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SpeedTestScreen()))),
                  _statCard('48.7', 'Mbps Up', Icons.upload_outlined,
                    const Color(0xFF00B8D9), () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SpeedTestScreen()))),
                  _statCard('${state.usedGB.toInt()} GB', 'Data Used',
                    Icons.data_usage, const Color(0xFFFFAB00), null),
                  _statCard('8 ms', 'Ping', Icons.network_check,
                    const Color(0xFF36B37E), () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const DiagnosticsScreen()))),
                ],
              ),
              const SizedBox(height: 12),

              // Data Usage Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Monthly Data Usage',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14,
                            color: Color(0xFF172B4D))),
                      const SizedBox(height: 10),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${state.usedGB.toInt()} GB used',
                            style: const TextStyle(fontSize: 12, color: Color(0xFF6B778C))),
                          Text('${state.totalGB.toInt()} GB total',
                            style: const TextStyle(fontSize: 12, color: Color(0xFF6B778C))),
                        ]),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: state.usagePercent,
                          backgroundColor: const Color(0xFFDFE1E6),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            state.usagePercent > 0.8
                                ? const Color(0xFFFF5630)
                                : state.usagePercent > 0.6
                                    ? const Color(0xFFFFAB00)
                                    : const Color(0xFF36B37E)),
                          minHeight: 8,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text('${(state.totalGB - state.usedGB).toInt()} GB remaining · Resets Jun 1',
                        style: const TextStyle(fontSize: 11, color: Color(0xFF6B778C))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Warning if usage > 60%
              if (state.usagePercent > 0.6)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFAE6),
                    borderRadius: BorderRadius.circular(10),
                    border: const Border(left: BorderSide(color: Color(0xFFFFAB00), width: 3)),
                  ),
                  child: Row(children: [
                    const Icon(Icons.warning_amber_outlined,
                      color: Color(0xFFFFAB00), size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(
                      'You\'ve used ${(state.usagePercent * 100).toInt()}% of your data. '
                      'Consider upgrading your plan.',
                      style: const TextStyle(fontSize: 12, color: Color(0xFF974F0C)))),
                  ]),
                ),

              // Quick Actions
              const Text('Quick Actions',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                    color: Color(0xFF6B778C), letterSpacing: 0.8)),
              const SizedBox(height: 8),
              GridView.count(
                crossAxisCount: 2, shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10, mainAxisSpacing: 10,
                childAspectRatio: 2.8,
                children: [
                  _actionBtn(context, Icons.speed, 'Speed Test',
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SpeedTestScreen()))),
                  _actionBtn(context, Icons.devices_outlined, 'My Devices',
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DevicesScreen()))),
                  _actionBtn(context, Icons.network_check, 'Diagnostics',
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DiagnosticsScreen()))),
                  _actionBtn(context, Icons.person_outline, 'Profile',
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()))),
                ],
              ),
              const SizedBox(height: 12),

              // Recent Activity
              const Text('Recent Activity',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                    color: Color(0xFF6B778C), letterSpacing: 0.8)),
              const SizedBox(height: 8),
              Card(
                child: Column(children: [
                  _activityItem('Bill Payment', 'May 1, 2026',
                    Icons.payments_outlined, 'NPR 1,724', 'Paid', true),
                  const Divider(height: 1),
                  _activityItem('Plan Upgraded', 'Apr 5, 2026',
                    Icons.upgrade, '100 Mbps', 'Done', true),
                  const Divider(height: 1),
                  _activityItem('Maintenance', 'Mar 22, 2026',
                    Icons.build_outlined, 'Scheduled', 'Resolved', true),
                ]),
              ),
              const SizedBox(height: 8),
            ])),
          ),
        ],
      ),
    );
  }

  Widget _badge(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
    child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
  );

  Widget _statCard(String value, String label, IconData icon, Color color,
      VoidCallback? onTap) => GestureDetector(
    onTap: onTap,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: color, size: 20),
          const Spacer(),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color)),
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF6B778C))),
        ]),
      ),
    ),
  );

  Widget _actionBtn(BuildContext context, IconData icon, String label,
      VoidCallback onTap) => OutlinedButton.icon(
    onPressed: onTap,
    icon: Icon(icon, size: 18),
    label: Text(label),
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFF0052CC),
      side: const BorderSide(color: Color(0xFF0052CC)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );

  Widget _activityItem(String title, String date, IconData icon,
      String value, String status, bool isSuccess) => ListTile(
    leading: CircleAvatar(
      backgroundColor: isSuccess
          ? const Color(0xFFE3FCEF) : const Color(0xFFFFABE6),
      child: Icon(icon, size: 18,
        color: isSuccess ? const Color(0xFF006644) : const Color(0xFF0052CC)),
    ),
    title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
    subtitle: Text(date, style: const TextStyle(fontSize: 11)),
    trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
      Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: const Color(0xFFE3FCEF), borderRadius: BorderRadius.circular(10)),
        child: Text(status, style: const TextStyle(fontSize: 10,
            color: Color(0xFF006644), fontWeight: FontWeight.w700)),
      ),
    ]),
  );
}
