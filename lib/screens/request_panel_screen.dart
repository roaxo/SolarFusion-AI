import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/controllers/request_controller.dart'; // Adjust path
import 'package:solarfusion/widgets/custom_textfield.dart'; // Adjust path

class RequestPanelScreen extends StatelessWidget {
  const RequestPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reqController = Get.find<RequestController>();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 210,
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
                                    color: colorScheme.onPrimary.withOpacity(
                                      0.2,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.arrow_back_ios_new,
                                    color: colorScheme.onPrimary,
                                    size: 18,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Solar Panel Order',
                                style: TextStyle(
                                  color: colorScheme.onPrimary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const Spacer(),
                              const SizedBox(width: 40),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: colorScheme.onPrimary.withOpacity(
                                    0.15,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(
                                  Icons.solar_power_rounded,
                                  color: colorScheme.onPrimary,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 4),
                                    Text(
                                      'Accurate data ensures the best\nsolar solution for your place.',
                                      style: TextStyle(
                                        color: colorScheme.onPrimary
                                            .withOpacity(0.8),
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

                // Progress pill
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
                          color: colorScheme.primary.withOpacity(0.8),
                          blurRadius: 12,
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

          // ── Form content ─────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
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
                      controller: reqController.numOfHighDevicesController,
                      keyboardType: TextInputType.number,
                      hintText: 'Number of High-Power Devices',
                    ),
                    const SizedBox(height: 12),
                    CustomTextfield(
                      controller: reqController.numOfHomeResidentController,
                      keyboardType: TextInputType.number,
                      hintText: 'Number of Home Residents',
                    ),
                  ],
                ),

                const SizedBox(height: 20),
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
                            color: colorScheme.primary.withValues(alpha: 0.8),
                            fontSize: 13,
                          ),
                          prefixIcon: Container(
                            margin: const EdgeInsets.all(10),
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color: colorScheme.primary.withValues(alpha: 0.1),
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
                    Divider(color: colorScheme.outlineVariant, height: 1),
                    CustomTextfield(
                      controller: reqController.addressController,
                      hintText: 'Street Address',
                    ),
                  ],
                ),
                const SizedBox(height: 20),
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
                          width: reqController.locationPicked.value ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: colorScheme.primary.withOpacity(0.1),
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

                // Submit button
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
                color: isActive ? colorScheme.onPrimary : colorScheme.tertiary,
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
