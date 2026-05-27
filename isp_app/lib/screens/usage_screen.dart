import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';

class UsageScreen extends StatelessWidget {
  const UsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Data Usage')),
      backgroundColor: const Color(0xFFF4F5F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(children: [
          // Donut chart card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                const Text('May 2026', style: TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 15,
                    color: Color(0xFF172B4D))),
                const SizedBox(height: 14),
                SizedBox(
                  height: 140,
                  child: Stack(alignment: Alignment.center, children: [
                    CustomPaint(
                      size: const Size(140, 140),
                      painter: _DonutPainter(state.usagePercent),
                    ),
                    Column(mainAxisSize: MainAxisSize.min, children: [
                      Text('${(state.usagePercent * 100).toInt()}%',
                        style: const TextStyle(fontSize: 26,
                            fontWeight: FontWeight.w800, color: Color(0xFF172B4D))),
                      Text('${state.usedGB.toInt()} / ${state.totalGB.toInt()} GB',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF6B778C))),
                    ]),
                  ]),
                ),
                const SizedBox(height: 14),
                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  _legendItem('Used', '${state.usedGB.toInt()} GB', const Color(0xFFFFAB00)),
                  _legendItem('Remaining',
                    '${(state.totalGB - state.usedGB).toInt()} GB', const Color(0xFF36B37E)),
                  _legendItem('Total', '${state.totalGB.toInt()} GB', const Color(0xFF0052CC)),
                ]),
              ]),
            ),
          ),
          const SizedBox(height: 12),

          // Stats grid
          GridView.count(
            crossAxisCount: 2, shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10, mainAxisSpacing: 10,
            childAspectRatio: 1.8,
            children: [
              _statCard('312 GB', 'Used this month', const Color(0xFF0052CC)),
              _statCard('188 GB', 'Remaining', const Color(0xFF36B37E)),
              _statCard('18.4 GB', 'Avg daily use', const Color(0xFF00B8D9)),
              _statCard('5 days', 'Until reset', const Color(0xFFFFAB00)),
            ],
          ),
          const SizedBox(height: 12),

          // Top apps
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Top Apps', style: TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF172B4D))),
                const SizedBox(height: 12),
                _appUsageRow('YouTube', 89, 312, '📺', const Color(0xFFFF5630)),
                _appUsageRow('Zoom', 52, 312, '💻', const Color(0xFF0052CC)),
                _appUsageRow('Spotify', 31, 312, '🎵', const Color(0xFF36B37E)),
                _appUsageRow('Chrome', 24, 312, '🌐', const Color(0xFFFFAB00)),
                _appUsageRow('Steam', 16, 312, '🎮', const Color(0xFF6554C0)),
                _appUsageRow('Other', 100, 312, '📦', const Color(0xFF6B778C)),
              ]),
            ),
          ),
          const SizedBox(height: 12),

          // Daily bar chart
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('This Week', style: TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF172B4D))),
                const SizedBox(height: 14),
                _weekBarChart(),
              ]),
            ),
          ),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }

  Widget _legendItem(String label, String value, Color color) => Column(
    children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(
          color: color, shape: BoxShape.circle)),
      const SizedBox(height: 4),
      Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
      Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF6B778C))),
    ],
  );

  Widget _statCard(String value, String label, Color color) => Card(
    elevation: 0,
    color: const Color(0xFFF4F5F7),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: color)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF6B778C))),
      ]),
    ),
  );

  Widget _appUsageRow(String name, int gb, int total, String emoji, Color color) {
    final pct = gb / total;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(children: [
        Text(emoji, style: const TextStyle(fontSize: 18)),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            Text('$gb GB', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: pct, minHeight: 6,
              backgroundColor: const Color(0xFFDFE1E6),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ])),
      ]),
    );
  }

  Widget _weekBarChart() {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const values = [14.2, 18.7, 22.1, 12.5, 20.3, 9.8, 24.6];
    const maxVal = 24.6;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(7, (i) {
        final h = (values[i] / maxVal) * 80;
        final isToday = i == 6;
        return Expanded(
          child: Column(children: [
            Text('${values[i].toStringAsFixed(0)}',
              style: TextStyle(fontSize: 9, color: isToday
                  ? const Color(0xFF0052CC) : const Color(0xFF6B778C))),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOut,
              height: h,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                color: isToday
                    ? const Color(0xFFFFAB00) : const Color(0xFF0052CC),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
              ),
            ),
            const SizedBox(height: 4),
            Text(days[i], style: const TextStyle(fontSize: 10, color: Color(0xFF6B778C))),
          ]),
        );
      }),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final double progress;
  _DonutPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    import_math:
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 12;
    const startAngle = -3.14159 / 2;
    const fullSweep = 3.14159 * 2;

    final bgPaint = Paint()
      ..color = const Color(0xFFDFE1E6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18;
    canvas.drawCircle(center, radius, bgPaint);

    final fgPaint = Paint()
      ..color = progress > 0.8 ? const Color(0xFFFF5630)
          : progress > 0.6 ? const Color(0xFFFFAB00) : const Color(0xFF36B37E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius),
        startAngle, fullSweep * progress, false, fgPaint);
  }

  @override
  bool shouldRepaint(_DonutPainter old) => old.progress != progress;
}
