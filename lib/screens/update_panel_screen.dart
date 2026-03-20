import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/common/Tcolor.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/models/panel_model.dart';

class UpdatePanelScreen extends StatelessWidget {
  final PanelModel panel;
  UpdatePanelScreen({required this.panel});

  final panelController = Get.find<PanelController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColor.uiSecondary,
      body: CustomScrollView(
        slivers: [
          // ── Hero Header ───────────────────────────────────────────
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 185,
                  decoration: BoxDecoration(
                    color: TColor.primary,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(36),
                      bottomRight: Radius.circular(36),
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => Get.back(),
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: TColor.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(Icons.arrow_back_ios_new,
                                      color: TColor.white, size: 18),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Update Panel',
                                style: TextStyle(
                                  color: TColor.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              const SizedBox(width: 40),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: TColor.white.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(Icons.solar_power_rounded,
                                    color: TColor.white, size: 26),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      panel.name,
                                      style: TextStyle(
                                        color: TColor.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 3),
                                    Row(
                                      children: [
                                        Icon(Icons.qr_code_rounded,
                                            size: 11,
                                            color: TColor.white
                                                .withValues(alpha: 0.7)),
                                        const SizedBox(width: 4),
                                        Text(
                                          panel.panelSerial,
                                          style: TextStyle(
                                            color: TColor.white
                                                .withValues(alpha: 0.8),
                                            fontSize: 12,
                                            letterSpacing: 0.4,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: TColor.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '#${panel.id}',
                                  style: TextStyle(
                                    color: TColor.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Tip pill
                Positioned(
                  bottom: -18,
                  left: 24,
                  right: 24,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: TColor.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.info_outline_rounded,
                            size: 14, color: TColor.primary),
                        const SizedBox(width: 6),
                        Text(
                          'Leave empty to keep its current value',
                          style: TextStyle(
                            color: TColor.secondaryText,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Form ─────────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 42, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([

                // ── General section ───────────────────────────────
                _buildSectionLabel('General Info', Icons.info_outline_rounded),
                const SizedBox(height: 12),
                _buildCard(children: [
                  _buildField(
                    label: 'Panel Name',
                    hint: panel.name,
                    controller: panelController.nameCtrl,
                    icon: Icons.solar_power_rounded,
                  ),
                  _buildDivider(),
                  _buildField(
                    label: 'Serial Number',
                    hint: panel.panelSerial,
                    controller: panelController.panelSerialCtrl,
                    icon: Icons.qr_code_rounded,
                  ),
                ]),

                const SizedBox(height: 20),

                // ── Specs section ─────────────────────────────────
                _buildSectionLabel('Specifications', Icons.tune_rounded),
                const SizedBox(height: 12),
                _buildCard(children: [
                  _buildField(
                    label: 'Panel Area (m²)',
                    hint: '${panel.area}',
                    controller: panelController.areaCtrl,
                    icon: Icons.square_foot_outlined,
                    keyboardType: TextInputType.number,
                  ),
                  _buildDivider(),
                  _buildField(
                    label: 'Ability (kW)',
                    hint: '${panel.ability}',
                    controller: panelController.abilityCtrl,
                    icon: Icons.bolt_rounded,
                    keyboardType: TextInputType.number,
                  ),
                  _buildDivider(),
                  _buildField(
                    label: 'Price (\$)',
                    hint: '${panel.price}',
                    controller: panelController.priceCtrl,
                    icon: Icons.attach_money_rounded,
                    keyboardType: TextInputType.number,
                  ),
                ]),

                const SizedBox(height: 20),

                // ── Location section ──────────────────────────────
                _buildSectionLabel('Location', Icons.location_on_outlined),
                const SizedBox(height: 12),
                _buildCard(children: [
                  _buildField(
                    label: 'Latitude',
                    hint: '${panel.lat}',
                    controller: panelController.latCtrl,
                    icon: Icons.my_location_rounded,
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true, signed: true),
                  ),
                  _buildDivider(),
                  _buildField(
                    label: 'Longitude',
                    hint: '${panel.lng}',
                    controller: panelController.lngCtrl,
                    icon: Icons.my_location_rounded,
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true, signed: true),
                  ),
                ]),

                const SizedBox(height: 20),

                // ── Reference section ─────────────────────────────
                _buildSectionLabel('Reference', Icons.link_rounded),
                const SizedBox(height: 12),
                _buildCard(children: [
                  _buildField(
                    label: 'Request ID',
                    hint: '${panel.requestId}',
                    controller: panelController.requestIdCtrl,
                    icon: Icons.tag_rounded,
                    keyboardType: TextInputType.number,
                  ),
                ]),

                const SizedBox(height: 32),

                // ── Submit button ─────────────────────────────────
                Obx(() => SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: TColor.primary,
                          disabledBackgroundColor:
                              TColor.primary.withValues(alpha: 0.6),
                          elevation: 0,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: panelController.isLoading.value
                            ? null
                            : () => panelController.updatePanel(panel.id),
                        child: panelController.isLoading.value
                            ? SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: TColor.white,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.save_rounded,
                                      color: TColor.white, size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Save Changes',
                                    style: TextStyle(
                                      color: TColor.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    )),
                const SizedBox(height: 16),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String title, IconData icon) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 16,
          decoration: BoxDecoration(
            color: TColor.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Icon(icon, size: 15, color: TColor.primary),
        const SizedBox(width: 6),
        Text(
          title,
          style: TextStyle(
            color: TColor.textDark,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: TColor.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildDivider() => Divider(
        color: TColor.uiVariant,
        height: 1,
        indent: 16,
        endIndent: 16,
      );

  Widget _buildField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(
        color: TColor.textDark,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: TColor.primary.withValues(alpha: 0.8),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        hintText: hint,
        hintStyle: TextStyle(
          color: TColor.placeholder,
          fontSize: 14,
        ),
        prefixIcon: Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: TColor.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(icon, color: TColor.primary, size: 16),
        ),
        border: InputBorder.none,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
      ),
    );
  }
}