import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/controllers/request_controller.dart';
import 'package:solarfusion/widgets/custom_textfield.dart';

class OrderPanelScreen extends StatelessWidget {
  const OrderPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reqController = Get.find<RequestController>();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Column(
        children: [
          // ── FIXED TOP ─────────────────────────────────────────
          Material(
            elevation: 0,
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.only(bottom: 12),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 140,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(36),
                        bottomRight: Radius.circular(36),
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Order a Panel',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onPrimary,
                              ),
                            ),
                            const SizedBox(height: 15),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // ── Progress pill ──────────────────────────────
                  Positioned(
                    bottom: -18,
                    left: 24,
                    right: 24,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: colorScheme.primary.withOpacity(0.35),
                            blurRadius: 16,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Obx(
                        () => Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStep(
                              context,
                              1,
                              'Details',
                              reqController.currentStep.value >= 1,
                            ),
                            _buildStepDivider(context),
                            _buildStep(
                              context,
                              2,
                              'Location',
                              reqController.currentStep.value >= 2,
                            ),
                            _buildStepDivider(context),
                            _buildStep(
                              context,
                              3,
                              'Confirm',
                              reqController.currentStep.value >= 3,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 18 (pill offset) + ~44 (pill height) + 12 (shadow room)
          const SizedBox(height: 35),

          // ── SCROLLABLE CONTENT ─────────────────────────────────
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      const SizedBox(height: 16),

                      // ── Info banner ──────────────────────────
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHighest
                              .withOpacity(0.3),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: colorScheme.primary.withOpacity(0.5),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    colorScheme.primaryContainer,
                                    colorScheme.primaryContainer
                                        .withOpacity(0.6),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        colorScheme.primary.withOpacity(0.4),
                                    blurRadius: 10,
                                    offset: const Offset(2, 4),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.solar_power_rounded,
                                color: colorScheme.onPrimaryContainer,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Solar Optimization',
                                    style: TextStyle(
                                      color: colorScheme.onSurface,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.2,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Accurate data ensures the best solar solution for your place.',
                                    style: TextStyle(
                                      color: colorScheme.onSurfaceVariant,
                                      fontSize: 12,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),

                      // ── Usage Details ────────────────────────
                      _buildSectionLabel(
                        context,
                        'Usage Details',
                        Icons.devices_other_outlined,
                      ),
                      const SizedBox(height: 12),
                      _buildCard(
                        context,
                        children: [
                          CustomTextfield(
                            controller:
                                reqController.numOfHighDevicesController,
                            keyboardType: TextInputType.number,
                            hintText: 'Number of High-Power Devices',
                          ),
                          const SizedBox(height: 12),
                          CustomTextfield(
                            controller:
                                reqController.numOfHomeResidentController,
                            keyboardType: TextInputType.number,
                            hintText: 'Number of Home Residents',
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ── Dimensions ───────────────────────────
                      _buildSectionLabel(
                        context,
                        'Dimensions',
                        Icons.square_foot_outlined,
                      ),
                      const SizedBox(height: 12),
                      _buildCard(
                        context,
                        children: [
                          CustomTextfield(
                            controller: reqController.roofAreaController,
                            keyboardType: TextInputType.number,
                            hintText: 'Roof Area (m²)',
                          ),
                          const SizedBox(height: 12),
                          CustomTextfield(
                            controller: reqController.placeAreaController,
                            keyboardType: TextInputType.number,
                            hintText: 'Place Area (m²)',
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ── Place Details ────────────────────────
                      _buildSectionLabel(
                        context,
                        'Place Details',
                        Icons.home_work_outlined,
                      ),
                      const SizedBox(height: 12),
                      _buildCard(
                        context,
                        children: [
                          Obx(() {
                            return DropdownButtonFormField<int>(
                              value: reqController.placeTypes.isEmpty
                                  ? null
                                  : reqController.selectedPlace.value,
                              dropdownColor: colorScheme.surface,
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: colorScheme.primary,
                              ),
                              decoration: InputDecoration(
                                labelText: 'Place Type',
                                labelStyle: TextStyle(
                                  color: colorScheme.primary
                                      .withValues(alpha: 0.8),
                                  fontSize: 13,
                                ),
                                prefixIcon: Container(
                                  margin: const EdgeInsets.all(10),
                                  padding: const EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    color: colorScheme.primary
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  child: Icon(
                                    Icons.category_outlined,
                                    color: colorScheme.primary,
                                    size: 17,
                                  ),
                                ),
                                filled: true,
                                fillColor: Colors.transparent,
                                border: InputBorder.none,
                              ),
                              items: reqController.placeTypes
                                  .map(
                                    (place) => DropdownMenuItem<int>(
                                      value: place.id,
                                      child: Text(
                                        place.name,
                                        style: TextStyle(
                                          color: colorScheme.onSurface,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  reqController.selectedPlace.value = val;
                                }
                              },
                            );
                          }),
                          Divider(
                            color: colorScheme.outlineVariant,
                            height: 1,
                          ),
                          CustomTextfield(
                            controller: reqController.addressController,
                            hintText: 'Street Address',
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ── Location picker ──────────────────────
                      _buildSectionLabel(
                        context,
                        'Location',
                        Icons.location_on_outlined,
                      ),
                      const SizedBox(height: 12),
                      Obx(
                        () => GestureDetector(
                          onTap: reqController.openMapPicker,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: reqController.locationPicked.value
                                  ? colorScheme.primary.withOpacity(0.06)
                                  : colorScheme.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: reqController.locationPicked.value
                                    ? colorScheme.primary.withOpacity(0.4)
                                    : colorScheme.outlineVariant,
                                width:
                                    reqController.locationPicked.value ? 1.5 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color:
                                        colorScheme.primary.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    reqController.locationPicked.value
                                        ? Icons.location_on_rounded
                                        : Icons.add_location_alt_outlined,
                                    color: colorScheme.primary,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: reqController.locationPicked.value
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Location Selected',
                                              style: TextStyle(
                                                color: colorScheme.primary,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                            Text(
                                              '${reqController.pickedLocation.value.latitude.toStringAsFixed(5)}, ${reqController.pickedLocation.value.longitude.toStringAsFixed(5)}',
                                              style: TextStyle(
                                                color: colorScheme.onSurface
                                                    .withOpacity(0.6),
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        )
                                      : Text(
                                          'Tap to pick location on map',
                                          style: TextStyle(
                                            color: colorScheme.tertiary,
                                            fontSize: 14,
                                          ),
                                        ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: colorScheme.primary,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      // ── Submit button ────────────────────────
                      Obx(
                        () => SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: reqController.isLoading.value
                                ? null
                                : reqController.submitDetails,
                            child: reqController.isLoading.value
                                ? SizedBox(
                                    height: 22,
                                    width: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: colorScheme.onPrimary,
                                    ),
                                  )
                                : const Text('Submit Request'),
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Helpers — unchanged ──────────────────────────────────────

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
        Icon(icon, size: 16, color: colorScheme.primary),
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
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: Column(children: children),
    );
  }

  Widget _buildStep(
    BuildContext context,
    int number,
    String label,
    bool isActive,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isActive ? colorScheme.primary : colorScheme.outlineVariant,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$number',
              style: TextStyle(
                color:
                    isActive ? colorScheme.onPrimary : colorScheme.tertiary,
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
            color: isActive ? colorScheme.primary : colorScheme.tertiary,
            fontSize: 12,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildStepDivider(BuildContext context) {
    return Expanded(
      child: Container(
        height: 1,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        color: Theme.of(context).colorScheme.outlineVariant,
      ),
    );
  }
}