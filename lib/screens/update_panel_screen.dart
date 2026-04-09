import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/models/panel_model.dart';


class UpdatePanelScreen extends StatelessWidget {
  final PanelModel panel;
  UpdatePanelScreen({super.key, required this.panel});

  final panelController = Get.find<PanelController>();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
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
                    color: colorScheme.primary,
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
                                    color: colorScheme.onPrimary.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(Icons.arrow_back_ios_new,
                                      color: colorScheme.onPrimary, size: 18),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Update Panel',
                                style: TextStyle(
                                  color: colorScheme.onPrimary,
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
                                  color: colorScheme.onPrimary.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(Icons.solar_power_rounded,
                                    color: colorScheme.onPrimary, size: 26),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      panel.name,
                                      style: TextStyle(
                                        color: colorScheme.onPrimary,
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
                                            color: colorScheme.onPrimary.withOpacity(0.7)),
                                        const SizedBox(width: 4),
                                        Text(
                                          panel.panelSerial,
                                          style: TextStyle(
                                            color: colorScheme.onPrimary.withOpacity(0.8),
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
                                  color: colorScheme.onPrimary.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '#${panel.id}',
                                  style: TextStyle(
                                    color: colorScheme.onPrimary,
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
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.shadow.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.info_outline_rounded,
                            size: 14, color: colorScheme.primary),
                        const SizedBox(width: 6),
                        Text(
                          'Leave empty to keep current value',
                          style: TextStyle(
                            color: colorScheme.onSurface.withOpacity(0.7),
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
                _buildSectionLabel(context, 'General Info', Icons.info_outline_rounded),
                const SizedBox(height: 12),
                _buildCard(context, children: [
                  _buildField(
                    context,
                    label: 'Panel Name',
                    hint: panel.name,
                    controller: panelController.nameCtrl,
                    icon: Icons.solar_power_rounded,
                  ),
                  _buildDivider(context),
                  _buildField(
                    context,
                    label: 'Serial Number',
                    hint: panel.panelSerial,
                    controller: panelController.panelSerialCtrl,
                    icon: Icons.qr_code_rounded,
                  ),
                ]),

                const SizedBox(height: 20),
                _buildSectionLabel(context, 'Specifications', Icons.tune_rounded),
                const SizedBox(height: 12),
                _buildCard(context, children: [
                  _buildField(
                    context,
                    label: 'Panel Area (m²)',
                    hint: '${panel.area}',
                    controller: panelController.areaCtrl,
                    icon: Icons.square_foot_outlined,
                    keyboardType: TextInputType.number,
                  ),
                  _buildDivider(context),
                  _buildField(
                    context,
                    label: 'Ability (kW)',
                    hint: '${panel.ability}',
                    controller: panelController.abilityCtrl,
                    icon: Icons.bolt_rounded,
                    keyboardType: TextInputType.number,
                  ),
                  _buildDivider(context),
                  _buildField(
                    context,
                    label: 'Price (\$)',
                    hint: '${panel.price}',
                    controller: panelController.priceCtrl,
                    icon: Icons.attach_money_rounded,
                    keyboardType: TextInputType.number,
                  ),
                ]),

                const SizedBox(height: 20),
                _buildSectionLabel(context, 'Location', Icons.location_on_outlined),
                const SizedBox(height: 12),
                _buildCard(context, children: [
                  _buildField(
                    context,
                    label: 'Latitude',
                    hint: '${panel.lat}',
                    controller: panelController.latCtrl,
                    icon: Icons.my_location_rounded,
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true, signed: true),
                  ),
                  _buildDivider(context),
                  _buildField(
                    context,
                    label: 'Longitude',
                    hint: '${panel.lng}',
                    controller: panelController.lngCtrl,
                    icon: Icons.my_location_rounded,
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true, signed: true),
                  ),
                ]),

                const SizedBox(height: 20),
                _buildSectionLabel(context, 'Reference', Icons.link_rounded),
                const SizedBox(height: 12),
                _buildCard(context, children: [
                  _buildField(
                    context,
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
                        onPressed: panelController.isLoading.value
                            ? null
                            : () => panelController.updatePanel(panel.id),
                        child: panelController.isLoading.value
                            ? SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: colorScheme.onPrimary,
                                ),
                              )
                            : const Text('Save Changes'),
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

  Widget _buildSectionLabel(BuildContext context, String title, IconData icon) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          width: 3,
          height: 16,
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Icon(icon, size: 15, color: colorScheme.primary),
        const SizedBox(width: 6),
        Text(
          title,
          style: TextStyle(
            color: colorScheme.onSurface,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildCard(BuildContext context, {required List<Widget> children}) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildDivider(BuildContext context) => Divider(
        color: Theme.of(context).colorScheme.outlineVariant,
        height: 1,
        indent: 16,
        endIndent: 16,
      );

  Widget _buildField(
    BuildContext context, {
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(
        color: colorScheme.onSurface,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: colorScheme.primary.withOpacity(0.8),
          fontSize: 13,
        ),
        hintText: hint,
        hintStyle: TextStyle(
          color: colorScheme.tertiary,
          fontSize: 14,
        ),
        prefixIcon: Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(icon, color: colorScheme.primary, size: 16),
        ),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
      ),
    );
  }
}