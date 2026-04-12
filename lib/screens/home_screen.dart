import 'dart:math';
import 'package:flutter/material.dart';

// ── Energy point (Unchanged) ─────────────────────────────────────────
class EnergyPoint {
  final String value;
  final String label;
  final bool isTop;
  final double horizontalFraction;
  final Offset imageAnchorFraction;
  final double lineLengthFraction;

  const EnergyPoint({
    required this.value,
    required this.label,
    required this.isTop,
    required this.horizontalFraction,
    required this.imageAnchorFraction,
    this.lineLengthFraction = 1.0,
  });
}

// ── Screen ──────────────────────────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  final List<EnergyPoint> points = const [
    EnergyPoint(
      value: '12.6 kW',
      label: 'BATTERY',
      isTop: true,
      horizontalFraction: 0.53,
      imageAnchorFraction: Offset(0.53, 0.30),
      lineLengthFraction: 1.2,
    ),
    EnergyPoint(
      value: '1.1 kW',
      label: 'SOLAR',
      isTop: true,
      horizontalFraction: 0.70,
      imageAnchorFraction: Offset(0.70, 0.35),
      lineLengthFraction: 1.2,
    ),
    EnergyPoint(
      value: '1.4 kW · %',
      label: 'POWERWALL',
      isTop: false,
      horizontalFraction: 0.28,
      imageAnchorFraction: Offset(0.28, 0.70),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface, // Uses theme surface
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            Expanded(child: _buildEnergyView(context)),
            _buildBottomList(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'My Home',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: colorScheme.onSurface,
                    size: 22,
                  ),
                ],
              ),
              Text(
                'Discharging',
                style: TextStyle(color: colorScheme.primary, fontSize: 14),
              ),
            ],
          ),
          const Spacer(),
          Icon(Icons.chat_bubble_outline, color: colorScheme.onSurface.withOpacity(0.5)),
          const SizedBox(width: 16),
          Icon(Icons.menu, color: colorScheme.onSurface.withOpacity(0.5)),
        ],
      ),
    );
  }

  Widget _buildEnergyView(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final topPoints = points.where((p) => p.isTop).toList();
    final bottomPoints = points.where((p) => !p.isTop).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalWidth = constraints.maxWidth;
        const labelRowHeight = 56.0;
        final imageHeight = constraints.maxHeight - labelRowHeight * 2;

        return AnimatedBuilder(
          animation: _ctrl,
          builder: (context, _) {
            return Stack(
              children: [
                Column(
                  children: [
                    SizedBox(
                      height: labelRowHeight,
                      child: Stack(
                        children: topPoints.map((p) {
                          return Positioned(
                            left: p.horizontalFraction * totalWidth - 50,
                            top: 0,
                            width: 100,
                            child: _DataLabel(point: p),
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(
                      height: imageHeight,
                      child: Stack(
                        children: [
                          Image.asset(
                            'assets/images/final_house_version.png',
                            width: double.infinity,
                            height: imageHeight,
                            fit: BoxFit.contain,
                          ),
                          CustomPaint(
                            size: Size(totalWidth, imageHeight),
                            painter: EnergyOverlayPainter(
                              points: points,
                              progress: _ctrl.value,
                              colorScheme: colorScheme, // Pass theme to painter
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: labelRowHeight,
                      child: Stack(
                        children: bottomPoints.map((p) {
                          return Positioned(
                            left: p.horizontalFraction * totalWidth - 50,
                            top: 0,
                            width: 100,
                            child: _DataLabel(point: p),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildBottomList(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: Column(
        children: [
          _ListRow(
            icon: Icons.show_chart,
            title: 'Energy',
            subtitle: '91.5 kWh Generated Today',
          ),
          Divider(height: 1, color: colorScheme.outlineVariant, indent: 56),
          _ListRow(
            icon: Icons.eco_outlined,
            title: 'Impact',
            subtitle: '88% Self-Powered Today',
          ),
          Divider(height: 1, color: colorScheme.outlineVariant, indent: 56),
          const _ListRow(
            icon: Icons.bolt,
            title: 'Virtual Power Plant',
            subtitle: null,
          ),
        ],
      ),
    );
  }
}

// ── The combined painter (Theme Aware) ───────────────────────────────────────
class EnergyOverlayPainter extends CustomPainter {
  final List<EnergyPoint> points;
  final double progress;
  final ColorScheme colorScheme;

  const EnergyOverlayPainter({
    required this.points, 
    required this.progress,
    required this.colorScheme,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final point in points) {
      final lineX = point.horizontalFraction * size.width;
      final anchor = Offset(
        point.imageAnchorFraction.dx * size.width,
        point.imageAnchorFraction.dy * size.height,
      );

      final edgeY = point.isTop ? 0.0 : size.height;
      final lineStartY = anchor.dy;
      final lineEndY = lineStartY + (edgeY - lineStartY) * point.lineLengthFraction;

      _drawVerticalLine(canvas, lineX, lineStartY, lineEndY);
      _drawFlowingDots(canvas, anchor, lineX, lineEndY, point.isTop);
    }
  }

  void _drawVerticalLine(Canvas canvas, double x, double startY, double endY) {
    // Uses text color for the line (white in dark, black/grey in light)
    canvas.drawLine(
      Offset(x, startY),
      Offset(x, endY),
      Paint()
        ..color = colorScheme.onSurface.withOpacity(0.06)
        ..strokeWidth = 6
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawLine(
      Offset(x, startY),
      Offset(x, endY),
      Paint()
        ..color = colorScheme.onSurface.withOpacity(0.22)
        ..strokeWidth = 0.8,
    );
  }

  void _drawFlowingDots(Canvas canvas, Offset anchor, double lineX, double lineEndY, bool isTop) {
    const dotCount = 4;
    // Glow uses primary color (the blue energy color)
    final color = colorScheme.onSurface;

    for (int i = 0; i < dotCount; i++) {
      final t = ((progress + i / dotCount) % 1.0);
      Offset pos;
      double opacity;

      if (t < 0.3) {
        final localT = t / 0.3;
        pos = Offset.lerp(anchor, Offset(lineX, anchor.dy), localT)!;
        opacity = localT;
      } else {
        final localT = (t - 0.3) / 0.7;
        pos = Offset.lerp(Offset(lineX, anchor.dy), Offset(lineX, lineEndY), localT)!;
        opacity = (1.0 - localT).clamp(0.0, 1.0);
      }

      final smoothOpacity = (sin(t * pi) * opacity).clamp(0.0, 1.0);

      canvas.drawCircle(
        pos,
        7,
        Paint()
          ..color = color.withOpacity(0.15 * smoothOpacity)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawCircle(
        pos,
        2.5,
        Paint()..color = color.withOpacity(smoothOpacity),
      );
    }
  }

  @override
  bool shouldRepaint(EnergyOverlayPainter old) => old.progress != progress;
}

// ── Supporting widgets ───────────────────────────────────────────────────────
class _DataLabel extends StatelessWidget {
  final EnergyPoint point;
  const _DataLabel({required this.point});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final children = [
      Text(
        point.value,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      Text(
        point.label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: colorScheme.onSurface.withOpacity(0.38),
          fontSize: 10,
          letterSpacing: 0.8,
        ),
      ),
    ];
    return Column(
      mainAxisAlignment: point.isTop ? MainAxisAlignment.start : MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: point.isTop ? children : children.reversed.toList(),
    );
  }
}

class _ListRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  const _ListRow({required this.icon, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(icon, color: colorScheme.onSurface.withOpacity(0.54), size: 22),
      title: Text(
        title,
        style: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: TextStyle(color: colorScheme.onSurface.withOpacity(0.38), fontSize: 13),
            )
          : null,
      trailing: Icon(Icons.chevron_right, color: colorScheme.onSurface.withOpacity(0.24)),
    );
  }
}