import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:solarfusion/common/Tcolor.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/models/panel_model.dart';
import 'package:solarfusion/screens/update_panel_screen.dart';
import 'package:solarfusion/widgets/info_tile.dart';

class PanelCard extends StatelessWidget {
  final PanelModel panel;
  PanelCard({required this.panel});

  final panelController = Get.find<PanelController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: TColor.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          // ── Card header ─────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: TColor.primary.withValues(alpha: 0.05),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                // Solar panel icon
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: TColor.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.solar_power_rounded,
                    color: TColor.primary,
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
                          color: TColor.textDark,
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
                            color: TColor.secondaryText,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            panel.panelSerial,
                            style: TextStyle(
                              color: TColor.secondaryText,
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
                // Panel ID badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: TColor.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '#${panel.id}',
                    style: TextStyle(
                      color: TColor.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Card body ────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(
              children: [
                // Row 1: owner + ability
                Row(
                  children: [
                    InfoTile(
                      icon: Icons.person_outline_rounded,
                      label: 'Owner',
                      value: panel.owner,
                    ),
                    InfoTile(
                      icon: Icons.bolt_rounded,
                      label: 'Ability',
                      value: '${panel.ability} kW',
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Row 2: area + price
                Row(
                  children: [
                    InfoTile(
                      icon: Icons.square_foot_outlined,
                      label: 'Panel Area',
                      value: '${panel.area} m²',
                    ),
                    InfoTile(
                      icon: Icons.attach_money_rounded,
                      label: 'Price',
                      value: '\$${panel.price.toStringAsFixed(2)}',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    InfoTile(
                      icon: Icons.location_on,
                      label: 'Latitude',
                      value: '${panel.lat}',
                    ),
                    InfoTile(
                      icon: Icons.location_on,
                      label: 'Longitude',
                      value: '${panel.lng}',
                    ),
                  ],
                ),

                // Divider
                const SizedBox(height: 12),
                Divider(color: TColor.uiVariant, height: 1),
                const SizedBox(height: 12),

                // Address
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: TColor.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        panel.address,
                        style: TextStyle(
                          color: TColor.secondaryText,
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                Divider(color: TColor.uiVariant, height: 1),
                const SizedBox(height: 12),

                // Bottom row: request ref + install date
                Row(
                  children: [
                    // Request ref
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: TColor.uiSecondary,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: TColor.uiVariant),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.link_rounded,
                            size: 12,
                            color: TColor.secondaryText,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Req #${panel.requestId}',
                            style: TextStyle(
                              color: TColor.secondaryText,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    // Install date
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 12,
                          color: Colors.green[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('MMM d, yyyy').format(panel.creationDate),
                          style: TextStyle(
                            color: Colors.green[600],
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                Divider(color: TColor.uiVariant, height: 1),
                const SizedBox(height: 12),

                Row(
                  children: [
                    // Reject button
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.07),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.red.withValues(alpha: 0.25),
                          ),
                        ),
                        child: GestureDetector(
                          onTap: () => panelController.deletePanel(panel.id),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.close_rounded,
                                color: Colors.red[600],
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Delete',
                                style: TextStyle(
                                  color: Colors.red[600],
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Approve button
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Get.to(UpdatePanelScreen(panel:panel,)),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: TColor.btnHigh,
                            border: Border.all(color: TColor.primary),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.update_outlined,
                                color: TColor.primary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Update',
                                style: TextStyle(
                                  color: TColor.primaryText,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
