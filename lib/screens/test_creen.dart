// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:solarfusion/common/energy_colors.dart';
// import 'package:solarfusion/widgets/state_card.dart';

// // ── Energy point ─────────────────────────────────────────────────────────────
// class EnergyPoint {
//   final String value;
//   final String label;
//   final bool isTop;
//   final double horizontalFraction;
//   final Offset imageAnchorFraction;
//   final double lineLengthFraction;

//   const EnergyPoint({
//     required this.value,
//     required this.label,
//     required this.isTop,
//     required this.horizontalFraction,
//     required this.imageAnchorFraction,
//     this.lineLengthFraction = 1.0,
//   });
// }

// // ── Screen ────────────────────────────────────────────────────────────────────
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _ctrl;

//   final List<EnergyPoint> points = const [
//     EnergyPoint(
//       value: '12.6 kW',
//       label: 'BATTERY',
//       isTop: true,
//       horizontalFraction: 0.53,
//       imageAnchorFraction: Offset(0.53, 0.30),
//       lineLengthFraction: 1.2,
//     ),
//     EnergyPoint(
//       value: '1.1 kW',
//       label: 'SOLAR',
//       isTop: true,
//       horizontalFraction: 0.70,
//       imageAnchorFraction: Offset(0.70, 0.35),
//       lineLengthFraction: 1.2,
//     ),
//     EnergyPoint(
//       value: '1.4 kW · %',
//       label: 'POWERWALL',
//       isTop: false,
//       horizontalFraction: 0.28,
//       imageAnchorFraction: Offset(0.28, 0.70),
//     ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat();
//   }

//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return Scaffold(
//       backgroundColor: colorScheme.surface,
//       body: SafeArea(
//         child: CustomScrollView(
//           slivers: [
//             SliverToBoxAdapter(child: _buildHeader(context)),

//             SliverToBoxAdapter(
//               child: SizedBox(height: 320, child: _buildEnergyView()),
//             ),
//             SliverToBoxAdapter(child: _buildBottomList()),

//             // Expanded(flex: 5, child: _buildEnergyView(context)),
//             // Expanded(flex: 3, child: _buildBottomList(context)),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       child: Row(
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'My Home',
//                 style: TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w600,
//                   color: colorScheme.onSurface,
//                 ),
//               ),
//               Text(
//                 'Discharging',
//                 style: TextStyle(color: colorScheme.primary, fontSize: 14),
//               ),
//             ],
//           ),
//           const Spacer(),
//         ],
//       ),
//     );
//   }

//   Widget _buildEnergyView(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;
//     final topPoints = points.where((p) => p.isTop).toList();
//     final bottomPoints = points.where((p) => !p.isTop).toList();

//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final totalWidth = constraints.maxWidth;
//         const labelRowHeight = 48.0;
//         final imageHeight = (constraints.maxHeight - labelRowHeight * 2).clamp(
//           0.0,
//           double.infinity,
//         );

//         return AnimatedBuilder(
//           animation: _ctrl,
//           builder: (context, _) {
//             return Stack(
//               children: [
//                 Column(
//                   children: [
//                     SizedBox(
//                       height: labelRowHeight,
//                       child: Stack(
//                         children: topPoints.map((p) {
//                           return Positioned(
//                             left: p.horizontalFraction * totalWidth - 50,
//                             top: 0,
//                             width: 100,
//                             child: _DataLabel(point: p),
//                           );
//                         }).toList(),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                       child: SizedBox(
//                         height: imageHeight,
//                         child: Stack(
//                           children: [
//                             Image.asset(
//                               'assets/images/alt_home.png',
//                               width: double.infinity,
//                               height: imageHeight,
//                               fit: BoxFit.contain,
//                             ),
//                             CustomPaint(
//                               size: Size(totalWidth, imageHeight),
//                               painter: EnergyOverlayPainter(
//                                 points: points,
//                                 progress: _ctrl.value,
//                                 colorScheme: colorScheme,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: labelRowHeight,
//                       child: Stack(
//                         children: bottomPoints.map((p) {
//                           return Positioned(
//                             left: p.horizontalFraction * totalWidth - 50,
//                             top: 0,
//                             width: 100,
//                             child: _DataLabel(point: p),
//                           );
//                         }).toList(),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget _buildBottomList(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;
//     final energyColors = theme.extension<EnergyColors>()!;
//     final isDark = theme.brightness == Brightness.dark;

//     return Container(
//       decoration: BoxDecoration(
//         border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
//       ),
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ── kWh + System online ──────────────────────────────────────
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 RichText(
//                   text: TextSpan(
//                     children: [
//                       TextSpan(
//                         text: '18.4',
//                         style: TextStyle(
//                           color: colorScheme.onSurface,
//                           fontSize: 36,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       TextSpan(
//                         text: ' kWh',
//                         style: TextStyle(
//                           color: colorScheme.onSurfaceVariant,
//                           fontSize: 20,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: energyColors.grid.withValues(alpha: 0.12),
//                     borderRadius: BorderRadius.circular(20),
//                     border: Border.all(
//                       color: energyColors.grid.withValues(alpha: 0.35),
//                       width: 1,
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Container(
//                         width: 8,
//                         height: 8,
//                         decoration: BoxDecoration(
//                           color: energyColors.grid,
//                           shape: BoxShape.circle,
//                         ),
//                       ),
//                       const SizedBox(width: 6),
//                       Text(
//                         'System online',
//                         style: TextStyle(
//                           color: energyColors.grid,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 16),

//             // ── Stat cards ───────────────────────────────────────────────
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//               decoration: BoxDecoration(
//                 color: colorScheme.surfaceContainerHighest.withValues(
//                   alpha: isDark ? 0.25 : 0.15,
//                 ),
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: StatCard(
//                       icon: Icons.wb_sunny_outlined,
//                       iconColor: energyColors.solar,
//                       iconBgColor: energyColors.solar.withValues(alpha: 0.15),
//                       value: '18.4',
//                       label: 'Solar kWh',
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: StatCard(
//                       icon: Icons.battery_charging_full_outlined,
//                       iconColor: energyColors.battery,
//                       iconBgColor: energyColors.battery.withValues(alpha: 0.15),
//                       value: '84%',
//                       label: 'Battery',
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: StatCard(
//                       icon: Icons.bolt,
//                       iconColor: energyColors.grid,
//                       iconBgColor: energyColors.grid.withValues(alpha: 0.15),
//                       value: '3.2',
//                       label: 'Grid kWh',
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 14),

//             // ── EV Charging ──────────────────────────────────────────────
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: colorScheme.surfaceContainerHighest.withValues(
//                   alpha: isDark ? 0.2 : 0.08,
//                 ),
//                 borderRadius: BorderRadius.circular(16),
//                 border: Border.all(
//                   color: colorScheme.outlineVariant.withValues(alpha: 0.5),
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'EV Charging',
//                         style: TextStyle(
//                           color: colorScheme.onSurface,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: energyColors.ev.withValues(alpha: 0.12),
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(
//                             color: energyColors.ev.withValues(alpha: 0.35),
//                             width: 1,
//                           ),
//                         ),
//                         child: Text(
//                           'Active',
//                           style: TextStyle(
//                             color: energyColors.ev,
//                             fontSize: 13,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 14),
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(6),
//                     child: LinearProgressIndicator(
//                       value: 0.72,
//                       minHeight: 8,
//                       backgroundColor: colorScheme.outlineVariant.withValues(
//                         alpha: 0.25,
//                       ),
//                       valueColor: AlwaysStoppedAnimation<Color>(
//                         energyColors.ev,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         '72% charged',
//                         style: TextStyle(
//                           color: colorScheme.onSurfaceVariant,
//                           fontSize: 13,
//                         ),
//                       ),
//                       Text(
//                         '~40 min left',
//                         style: TextStyle(
//                           color: colorScheme.onSurfaceVariant,
//                           fontSize: 13,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 14),

//             // ── Savings + CO₂ ────────────────────────────────────────────
//             Row(
//               children: [
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 14,
//                     ),
//                     decoration: BoxDecoration(
//                       color: energyColors.solar.withValues(alpha: 0.12),
//                       borderRadius: BorderRadius.circular(16),
//                       border: Border.all(
//                         color: energyColors.solar.withValues(alpha: 0.25),
//                         width: 1,
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Savings',
//                           style: TextStyle(
//                             color: energyColors.solar,
//                             fontSize: 13,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(height: 6),
//                         Text(
//                           '\$12.80',
//                           style: TextStyle(
//                             color: colorScheme.onSurface,
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 14,
//                     ),
//                     decoration: BoxDecoration(
//                       color: energyColors.co2.withValues(alpha: 0.12),
//                       borderRadius: BorderRadius.circular(16),
//                       border: Border.all(
//                         color: energyColors.co2.withValues(alpha: 0.25),
//                         width: 1,
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'CO₂ saved',
//                           style: TextStyle(
//                             color: energyColors.co2,
//                             fontSize: 13,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(height: 6),
//                         Text(
//                           '8.3 kg',
//                           style: TextStyle(
//                             color: colorScheme.onSurface,
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ── Painter ───────────────────────────────────────────────────────────────────
// class EnergyOverlayPainter extends CustomPainter {
//   final List<EnergyPoint> points;
//   final double progress;
//   final ColorScheme colorScheme;

//   const EnergyOverlayPainter({
//     required this.points,
//     required this.progress,
//     required this.colorScheme,
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     for (final point in points) {
//       final lineX = point.horizontalFraction * size.width;
//       final anchor = Offset(
//         point.imageAnchorFraction.dx * size.width,
//         point.imageAnchorFraction.dy * size.height,
//       );

//       final edgeY = point.isTop ? 0.0 : size.height;
//       final lineStartY = anchor.dy;
//       final lineEndY =
//           lineStartY + (edgeY - lineStartY) * point.lineLengthFraction;

//       _drawVerticalLine(canvas, lineX, lineStartY, lineEndY);
//       _drawFlowingDots(canvas, anchor, lineX, lineEndY, point.isTop);
//     }
//   }

//   void _drawVerticalLine(Canvas canvas, double x, double startY, double endY) {
//     canvas.drawLine(
//       Offset(x, startY),
//       Offset(x, endY),
//       Paint()
//         ..color = colorScheme.onSurface.withOpacity(0.06)
//         ..strokeWidth = 6
//         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
//     );
//     canvas.drawLine(
//       Offset(x, startY),
//       Offset(x, endY),
//       Paint()
//         ..color = colorScheme.onSurface.withOpacity(0.22)
//         ..strokeWidth = 0.8,
//     );
//   }

//   void _drawFlowingDots(
//     Canvas canvas,
//     Offset anchor,
//     double lineX,
//     double lineEndY,
//     bool isTop,
//   ) {
//     const dotCount = 4;
//     final color = colorScheme.onSurface;

//     for (int i = 0; i < dotCount; i++) {
//       final t = ((progress + i / dotCount) % 1.0);
//       Offset pos;
//       double opacity;

//       if (t < 0.3) {
//         final localT = t / 0.3;
//         pos = Offset.lerp(anchor, Offset(lineX, anchor.dy), localT)!;
//         opacity = localT;
//       } else {
//         final localT = (t - 0.3) / 0.7;
//         pos = Offset.lerp(
//           Offset(lineX, anchor.dy),
//           Offset(lineX, lineEndY),
//           localT,
//         )!;
//         opacity = (1.0 - localT).clamp(0.0, 1.0);
//       }

//       final smoothOpacity = (sin(t * pi) * opacity).clamp(0.0, 1.0);

//       canvas.drawCircle(
//         pos,
//         7,
//         Paint()
//           ..color = color.withOpacity(0.15 * smoothOpacity)
//           ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
//       );
//       canvas.drawCircle(
//         pos,
//         2.5,
//         Paint()..color = color.withOpacity(smoothOpacity),
//       );
//     }
//   }

//   @override
//   bool shouldRepaint(EnergyOverlayPainter old) => old.progress != progress;
// }

// // ── Data label ────────────────────────────────────────────────────────────────
// class _DataLabel extends StatelessWidget {
//   final EnergyPoint point;
//   const _DataLabel({required this.point});

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;
//     final children = [
//       Text(
//         point.value,
//         textAlign: TextAlign.center,
//         style: TextStyle(
//           color: colorScheme.onSurface,
//           fontSize: 13,
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//       Text(
//         point.label,
//         textAlign: TextAlign.center,
//         style: TextStyle(
//           color: colorScheme.onSurface.withOpacity(0.38),
//           fontSize: 10,
//           letterSpacing: 0.8,
//         ),
//       ),
//     ];
//     return Column(
//       mainAxisAlignment: point.isTop
//           ? MainAxisAlignment.start
//           : MainAxisAlignment.end,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: point.isTop ? children : children.reversed.toList(),
//     );
//   }
// }
