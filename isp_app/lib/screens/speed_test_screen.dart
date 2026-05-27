import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import 'dart:math' as math;

class SpeedTestScreen extends StatelessWidget {
  const SpeedTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Speed Test')),
      backgroundColor: const Color(0xFFF4F5F7),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          // Speedometer Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                SizedBox(
                  height: 200, width: 200,
                  child: CustomPaint(
                    painter: _SpeedometerPainter(
                      value: state.downloadSpeed,
                      max: 150,
                      color: const Color(0xFF0052CC),
                    ),
                    child: Center(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Text(
                          state.downloadSpeed == 0 ? '--'
                              : state.downloadSpeed.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 36,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF172B4D))),
                        const Text('Mbps', style: TextStyle(
                            fontSize: 14, color: Color(0xFF6B778C))),
                        if (state.speedTestStatus.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(state.speedTestStatus,
                              style: const TextStyle(fontSize: 11,
                                  color: Color(0xFF6B778C)),
                              textAlign: TextAlign.center),
                          ),
                      ]),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _resultTile('Download', state.downloadSpeed,
                      Icons.download_outlined, const Color(0xFF0052CC)),
                    Container(width: 1, height: 40, color: const Color(0xFFDFE1E6)),
                    _resultTile('Upload', state.uploadSpeed,
                      Icons.upload_outlined, const Color(0xFF00B8D9)),
                    Container(width: 1, height: 40, color: const Color(0xFFDFE1E6)),
                    _resultTile('Ping', state.ping,
                      Icons.network_check, const Color(0xFF36B37E), unit: 'ms'),
                  ],
                ),
              ]),
            ),
          ),
          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity, height: 52,
            child: ElevatedButton.icon(
              onPressed: state.isSpeedTesting ? null
                  : () => context.read<AppState>().runSpeedTest(),
              icon: state.isSpeedTesting
                  ? const SizedBox(width: 18, height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.play_arrow_rounded),
              label: Text(state.isSpeedTesting ? 'Testing...' : 'Start Speed Test'),
            ),
          ),
          const SizedBox(height: 16),

          // Server info
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Server Info', style: TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 14,
                      color: Color(0xFF172B4D))),
                  const SizedBox(height: 10),
                  _infoRow('Test Server', 'Kathmandu, NP'),
                  _infoRow('ISP', 'NetLink Fiber'),
                  _infoRow('IPv4', '103.22.61.47'),
                  _infoRow('IPv6', '2400:1a00::1'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // History
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Test History', style: TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 14,
                      color: Color(0xFF172B4D))),
                  const SizedBox(height: 10),
                  _historyRow('Today 08:31', '↓ 94.2', '↑ 48.7', '8ms'),
                  _historyRow('Yesterday 19:12', '↓ 89.5', '↑ 44.1', '11ms'),
                  _historyRow('May 25 14:07', '↓ 96.1', '↑ 50.3', '7ms'),
                  _historyRow('May 24 09:45', '↓ 91.3', '↑ 46.8', '9ms'),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _resultTile(String label, double value, IconData icon, Color color,
      {String unit = 'Mbps'}) => Column(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: color, size: 18),
    const SizedBox(height: 4),
    Text(
      value == 0 ? '--' : value.toStringAsFixed(1),
      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: color)),
    Text(unit, style: const TextStyle(fontSize: 10, color: Color(0xFF6B778C))),
    Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF6B778C))),
  ]);

  Widget _infoRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF6B778C))),
      Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
          fontFamily: 'monospace')),
    ]),
  );

  Widget _historyRow(String time, String dl, String ul, String ping) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(children: [
      Expanded(child: Text(time, style: const TextStyle(fontSize: 12, color: Color(0xFF6B778C)))),
      Text('$dl  $ul  $ping',
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
    ]),
  );
}

class _SpeedometerPainter extends CustomPainter {
  final double value;
  final double max;
  final Color color;

  _SpeedometerPainter({required this.value, required this.max, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;
    const startAngle = math.pi * 0.75;
    const sweepAngle = math.pi * 1.5;
    final progress = (value / max).clamp(0.0, 1.0);

    final bgPaint = Paint()
      ..color = const Color(0xFFDFE1E6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius),
        startAngle, sweepAngle, false, bgPaint);

    if (progress > 0) {
      final fgPaint = Paint()
        ..shader = SweepGradient(
          startAngle: startAngle,
          endAngle: startAngle + sweepAngle * progress,
          colors: [const Color(0xFF00B8D9), color],
        ).createShader(Rect.fromCircle(center: center, radius: radius))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(Rect.fromCircle(center: center, radius: radius),
          startAngle, sweepAngle * progress, false, fgPaint);
    }

    // Tick marks
    final tickPaint = Paint()..color = const Color(0xFFDFE1E6)..strokeWidth = 2;
    for (int i = 0; i <= 6; i++) {
      final angle = startAngle + (sweepAngle / 6) * i;
      final outer = Offset(center.dx + (radius + 8) * math.cos(angle),
          center.dy + (radius + 8) * math.sin(angle));
      final inner = Offset(center.dx + (radius - 8) * math.cos(angle),
          center.dy + (radius - 8) * math.sin(angle));
      canvas.drawLine(outer, inner, tickPaint);
    }
  }

  @override
  bool shouldRepaint(_SpeedometerPainter old) =>
      old.value != value || old.max != max;
}
