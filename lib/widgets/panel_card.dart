import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/models/panel_model.dart';
import 'package:solarfusion/screens/update_panel_screen.dart';
import 'package:solarfusion/widgets/info_tile.dart';

class PanelCard extends StatelessWidget {
  final PanelModel panel;
  PanelCard({super.key, required this.panel});

  final panelController = Get.find<PanelController>();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withOpacity(0.45),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: colorScheme.primary.withOpacity(0.05),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.solar_power_rounded,
                    color: colorScheme.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        panel.name,
                        style: TextStyle(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(
                            Icons.qr_code_rounded,
                            size: 11,
                            color: colorScheme.tertiary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            panel.panelSerial,
                            style: TextStyle(
                              color: colorScheme.tertiary,
                              fontSize: 11,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '#${panel.id}',
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Card Body ────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(
              children: [
                Row(
                  children: [
                    InfoTile(icon: Icons.person_outline_rounded, label: 'Owner', value: panel.owner),
                    InfoTile(icon: Icons.bolt_rounded, label: 'Ability', value: '${panel.ability} kW'),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    InfoTile(icon: Icons.square_foot_outlined, label: 'Panel Area', value: '${panel.area} m²'),
                    InfoTile(icon: Icons.attach_money_rounded, label: 'Price', value: '\$${panel.price.toStringAsFixed(2)}'),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    InfoTile(icon: Icons.location_on, label: 'Lat', value: '${panel.lat}'),
                    InfoTile(icon: Icons.location_on, label: 'Lng', value: '${panel.lng}'),
                  ],
                ),
                const SizedBox(height: 12),
                Divider(color: colorScheme.outlineVariant, height: 1),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 14, color: colorScheme.primary),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        panel.address,
                        style: TextStyle(color: colorScheme.onSurface.withOpacity(0.7), fontSize: 13),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: colorScheme.outlineVariant),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.link_rounded, size: 12, color: colorScheme.tertiary),
                          const SizedBox(width: 4),
                          Text(
                            'Req #${panel.requestId}',
                            style: TextStyle(
                              color: colorScheme.tertiary,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined, size: 12, color: Colors.green[400]),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('MMM d, yyyy').format(panel.creationDate),
                          style: TextStyle(color: Colors.green[400], fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Divider(color: colorScheme.outlineVariant, height: 1),
                const SizedBox(height: 16),

                // ── Action Buttons ──────────────────────────────────
                Obx(() {
                  final isLoading = panelController.isLoading.value;
                  return Row(
                    children: [
                      // Delete Button
                      Expanded(
                        child: _actionButton(
                          label: 'Delete',
                          icon: Icons.close_rounded,
                          color: colorScheme.error,
                          onTap: isLoading ? null : () => panelController.deletePanel(panel.id),
                          isOutlined: true,
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Update Button
                      Expanded(
                        child: _actionButton(
                          label: 'Update',
                          icon: Icons.update_outlined,
                          color: colorScheme.primary,
                          onTap: isLoading ? null : () => Get.to(() => UpdatePanelScreen(panel: panel)),
                          isLoading: isLoading,
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback? onTap,
    bool isLoading = false,
    bool isOutlined = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: onTap == null ? 0.5 : 1.0,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isOutlined ? color.withOpacity(0.05) : color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.5)),
          ),
          child: isLoading
              ? Center(child: SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)))
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, color: isOutlined ? color : Colors.white, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      label,
                      style: TextStyle(color: isOutlined ? color : Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}