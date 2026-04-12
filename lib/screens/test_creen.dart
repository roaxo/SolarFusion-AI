// import 'package:flutter/material.dart';




// // ── Data models ────────────────────────────────────────────────────────────
// class EnergyPoint {
//   final String value;
//   final String label;
//   final bool isTop; // top or bottom of image
//   final double horizontalFraction; // 0.0–1.0 across image width

//   const EnergyPoint({
//     required this.value,
//     required this.label,
//     required this.isTop,
//     required this.horizontalFraction,
//   });
// }

// // ── Dashboard ──────────────────────────────────────────────────────────────
// class EnergyDashboard extends StatefulWidget {
//   const EnergyDashboard({super.key});
//   @override
//   State<EnergyDashboard> createState() => _EnergyDashboardState();
// }

// class _EnergyDashboardState extends State<EnergyDashboard>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _glowCtrl;

//   // These horizontal fractions match where the lines hit on YOUR house image.
//   // Adjust these after you drop in your asset.
//   final List<EnergyPoint> points = const [
//     EnergyPoint(value: '8.0 kW',  label: 'MODEL 3',    isTop: true,  horizontalFraction: 0.18),
//     EnergyPoint(value: '12.6 kW', label: 'SOLAR ROOF', isTop: true,  horizontalFraction: 0.50),
//     EnergyPoint(value: '1.1 kW',  label: 'HOME',       isTop: true,  horizontalFraction: 0.82),
//     EnergyPoint(value: '1.4 kW · 80%', label: 'POWERWALL', isTop: false, horizontalFraction: 0.38),
//     EnergyPoint(value: '4.9 kW',  label: 'GRID',       isTop: false, horizontalFraction: 0.65),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _glowCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat(reverse: true);
//   }

//   @override
//   void dispose() {
//     _glowCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(child: _buildEnergyView()),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       child: Row(
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: const [
//                   Text('My Home',
//                       style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.white)),
//                   SizedBox(width: 4),
//                   Icon(Icons.keyboard_arrow_down,
//                       color: Colors.white, size: 22),
//                 ],
//               ),
//               const Text('Discharging',
//                   style: TextStyle(color: Color(0xFF4A90D9), fontSize: 14)),
//             ],
//           ),
//           const Spacer(),
//           const Icon(Icons.chat_bubble_outline, color: Colors.white54),
//           const SizedBox(width: 16),
//           const Icon(Icons.menu, color: Colors.white54),
//         ],
//       ),
//     );
//   }

//   Widget _buildEnergyView() {
//     final topPoints = points.where((p) => p.isTop).toList();
//     final bottomPoints = points.where((p) => !p.isTop).toList();

//     return LayoutBuilder(builder: (context, constraints) {
//       final width = constraints.maxWidth;

//       return AnimatedBuilder(
//         animation: _glowCtrl,
//         builder: (context, _) {
//           return Stack(
//             children: [
//               Column(
//                 children: [
//                   // Top labels row
//                   SizedBox(
//                     height: 56,
//                     child: Stack(
//                       children: topPoints.map((p) {
//                         return Positioned(
//                           left: p.horizontalFraction * width - 50,
//                           top: 0,
//                           width: 100,
//                           child: _DataLabel(point: p),
//                         );
//                       }).toList(),
//                     ),
//                   ),

//                   // House image with lines drawn over it
//                   Expanded(
//                     child: Stack(
//                       children: [
//                         // ── Replace this placeholder with your Image.asset ──
//                         Image.asset(
//                           'assets/images/final_house.png',
//                           width: double.infinity,
//                           fit: BoxFit.cover,
//                         ),
//                         // _HousePlaceholder(), // remove when you have the asset

//                         // Lines painted over the image
//                         CustomPaint(
//                           size: Size(width, double.infinity),
//                           painter: _LinePainter(
//                             points: points,
//                             glowOpacity: _glowCtrl.value,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Bottom labels row
//                   SizedBox(
//                     height: 56,
//                     child: Stack(
//                       children: bottomPoints.map((p) {
//                         return Positioned(
//                           left: p.horizontalFraction * width - 50,
//                           top: 0,
//                           width: 100,
//                           child: _DataLabel(point: p),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           );
//         },
//       );
//     });
//   }

//   Widget _buildBottomList() {
//     return Container(
//       decoration: const BoxDecoration(
//         border: Border(top: BorderSide(color: Colors.white10)),
//       ),
//       child: Column(
//         children: [
//           _ListRow(
//             icon: Icons.show_chart,
//             title: 'Energy',
//             subtitle: '91.5 kWh Generated Today',
//           ),
//           const Divider(height: 1, color: Colors.white10, indent: 56),
//           _ListRow(
//             icon: Icons.eco_outlined,
//             title: 'Impact',
//             subtitle: '88% Self-Powered Today',
//           ),
//           const Divider(height: 1, color: Colors.white10, indent: 56),
//           _ListRow(
//             icon: Icons.bolt,
//             title: 'Virtual Power Plant',
//             subtitle: null,
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ── Data label widget ──────────────────────────────────────────────────────
// class _DataLabel extends StatelessWidget {
//   final EnergyPoint point;
//   const _DataLabel({required this.point});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: point.isTop
//           ? MainAxisAlignment.start
//           : MainAxisAlignment.end,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: point.isTop
//           ? [
//               Text(point.value,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w600)),
//               Text(point.label,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                       color: Colors.white38, fontSize: 10, letterSpacing: 0.8)),
//             ]
//           : [
//               Text(point.label,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                       color: Colors.white38, fontSize: 10, letterSpacing: 0.8)),
//               Text(point.value,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w600)),
//             ],
//     );
//   }
// }

// // ── Line painter ───────────────────────────────────────────────────────────
// class _LinePainter extends CustomPainter {
//   final List<EnergyPoint> points;
//   final double glowOpacity;

//   _LinePainter({required this.points, required this.glowOpacity});

//   @override
//   void paint(Canvas canvas, Size size) {
//     for (final point in points) {
//       final x = point.horizontalFraction * size.width;

//       // Glow layer
//       canvas.drawLine(
//         Offset(x, 0),
//         Offset(x, size.height),
//         Paint()
//           ..color = const Color.fromARGB(255, 0, 0, 0).withOpacity(0.04 + glowOpacity * 0.06)
//           ..strokeWidth = 6
//           ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
//       );

//       // Core line — subtle white, like Tesla's UI
//       canvas.drawLine(
//         Offset(x, 0),
//         Offset(x, size.height),
//         Paint()
//           ..color = const Color.fromARGB(255, 4, 4, 4).withOpacity(0.25)
//           ..strokeWidth = 0.8,
//       );
//     }
//   }

//   @override
//   bool shouldRepaint(_LinePainter old) => old.glowOpacity != glowOpacity;
// }

// // ── Placeholder (swap with Image.asset once you have the house PNG) ────────
 
// // ── Bottom list row ────────────────────────────────────────────────────────
// class _ListRow extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String? subtitle;

//   const _ListRow({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.white54, size: 22),
//       title: Text(title,
//           style: const TextStyle(
//               color: Colors.white, fontWeight: FontWeight.w500, fontSize: 15)),
//       subtitle: subtitle != null
//           ? Text(subtitle!,
//               style: const TextStyle(color: Colors.white38, fontSize: 13))
//           : null,
//       trailing: const Icon(Icons.chevron_right, color: Colors.white24),
//     );
//   }
// }