import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/request_controller.dart';
import '../../widgets/custom_textfield.dart';
import '../../common/Tcolor.dart';
import 'location_picker_screen.dart';

class RequestPanelScreen extends StatelessWidget {
  const RequestPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<RequestController>();

    return Scaffold(
      backgroundColor: TColor.uiSecondary,
      body: CustomScrollView(
        slivers: [
          // ── Hero Header ───────────────────────────────────────────
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Green curved banner
                Container(
                  height: 210,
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
                          // Top row: back button + title
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => Get.back(),
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color:
                                        TColor.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(Icons.arrow_back_ios_new,
                                      color: TColor.white, size: 18),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Solar Panel Order',
                                style: TextStyle(
                                  color: TColor.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const Spacer(),
                              const SizedBox(width: 40), // balance
                            ],
                          ),
                          const SizedBox(height: 20),
                          // Icon + tagline
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color:
                                      TColor.white.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(Icons.solar_power_rounded,
                                    color: TColor.white, size: 32),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    // Text(
                                    //   'Let\'s Size Your System',
                                    //   style: TextStyle(
                                    //     color: TColor.white,
                                    //     fontSize: 17,
                                    //     fontWeight: FontWeight.bold,
                                    //   ),
                                    // ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Accurate data ensures the best\nsolar solution for your place.',
                                      style: TextStyle(
                                        color: TColor.white
                                            .withValues(alpha: 0.8),
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Progress pill — overlaps banner bottom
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
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStep(1, 'Details', true),
                        _buildStepDivider(),
                        _buildStep(2, 'Location', false),
                        _buildStepDivider(),
                        _buildStep(3, 'Confirm', false),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Form content ─────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 42, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // ── Usage section ──────────────────────────────────
                _buildSectionLabel('Usage Details', Icons.devices_other_outlined),
                const SizedBox(height: 12),

                _buildCard(children: [
                  CustomTextfield(
                    controller: ctrl.numOfHighDevicesController,
                    keyboardType: TextInputType.number,
                    hintText: 'Number of High-Power Devices',
                  ),
                  const SizedBox(height: 12),
                  CustomTextfield(
                    controller: ctrl.numOfHomeResidentController,
                    keyboardType: TextInputType.number,
                    hintText: 'Number of Home Residents',
                  ),
                ]),

                const SizedBox(height: 20),

                // ── Dimensions section ────────────────────────────
                _buildSectionLabel('Dimensions', Icons.square_foot_outlined),
                const SizedBox(height: 12),

                _buildCard(children: [
                  CustomTextfield(
                    controller: ctrl.roofAreaController,
                    keyboardType: TextInputType.number,
                    hintText: 'Roof Area (m²)',
                  ),
                  const SizedBox(height: 12),
                  CustomTextfield(
                    controller: ctrl.placeAreaController,
                    keyboardType: TextInputType.number,
                    hintText: 'Place Area (m²)',
                  ),
                ]),

                const SizedBox(height: 20),

                // ── Place section ─────────────────────────────────
                _buildSectionLabel('Place Details', Icons.home_work_outlined),
                const SizedBox(height: 12),

                _buildCard(children: [
                  // Place type dropdown
                  Obx(
                    () => DropdownButtonFormField<int>(
                      value: ctrl.selectedPlaceTypeCode.value,
                      dropdownColor: TColor.white,
                      icon: Icon(Icons.keyboard_arrow_down_rounded,
                          color: TColor.primary),
                      decoration: InputDecoration(
                        labelText: 'Place Type',
                        labelStyle: TextStyle(
                          color: TColor.primary.withValues(alpha: 0.8),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                        prefixIcon: Container(
                          margin: const EdgeInsets.all(10),
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: TColor.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Icon(Icons.category_outlined,
                              color: TColor.primary, size: 17),
                        ),
                        filled: true,
                        fillColor: Colors.transparent,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 14),
                      ),
                      items: ctrl.placeTypeOptions.entries
                          .map(
                            (e) => DropdownMenuItem(
                              value: e.key,
                              child: Text(e.value,
                                  style: TextStyle(color: TColor.textDark)),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          ctrl.selectedPlaceTypeCode.value = val;
                        }
                      },
                    ),
                  ),

                  Divider(color: TColor.uiVariant, height: 1),

                  CustomTextfield(
                    controller: ctrl.addressController,
                    hintText: 'Street Address',
                  ),
                ]),

                const SizedBox(height: 20),

                // ── Location picker ───────────────────────────────
                _buildSectionLabel('Location', Icons.location_on_outlined),
                const SizedBox(height: 12),

                Obx(() => GestureDetector(
                      onTap: ctrl.openMapPicker,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: ctrl.locationPicked.value
                              ? TColor.primary.withValues(alpha: 0.06)
                              : TColor.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: ctrl.locationPicked.value
                                ? TColor.primary.withValues(alpha: 0.4)
                                : TColor.uiVariant,
                            width: ctrl.locationPicked.value ? 1.5 : 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: TColor.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                ctrl.locationPicked.value
                                    ? Icons.location_on_rounded
                                    : Icons.add_location_alt_outlined,
                                color: TColor.primary,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: ctrl.locationPicked.value
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Location Selected',
                                          style: TextStyle(
                                            color: TColor.primary,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          '${ctrl.pickedLocation.value.latitude.toStringAsFixed(5)}, '
                                          '${ctrl.pickedLocation.value.longitude.toStringAsFixed(5)}',
                                          style: TextStyle(
                                            color: TColor.secondaryText,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    )
                                  : Text(
                                      'Tap to pick location on map',
                                      style: TextStyle(
                                        color: TColor.placeholder,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                            ),
                            Icon(
                              ctrl.locationPicked.value
                                  ? Icons.edit_location_alt_outlined
                                  : Icons.chevron_right_rounded,
                              color: TColor.primary,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    )),

                const SizedBox(height: 32),

                // ── Submit button ─────────────────────────────────
                Obx(
                  () => SizedBox(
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
                      onPressed: ctrl.isLoading.value
                          ? null
                          : ctrl.submitDetails,
                      child: ctrl.isLoading.value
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
                                Icon(Icons.send_rounded,
                                    color: TColor.white, size: 18),
                                const SizedBox(width: 8),
                                Text(
                                  'Submit Request',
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
                  ),
                ),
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
        Icon(icon, size: 16, color: TColor.primary),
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
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildStep(int number, String label, bool isActive) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isActive ? TColor.primary : TColor.uiVariant,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$number',
              style: TextStyle(
                color: isActive ? TColor.white : TColor.placeholder,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            color: isActive ? TColor.primary : TColor.placeholder,
            fontSize: 12,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildStepDivider() {
    return Expanded(
      child: Container(
        height: 1,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        color: TColor.uiVariant,
      ),
    );
  }
}