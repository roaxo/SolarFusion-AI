import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/common/Tcolor.dart';
import 'package:solarfusion/models/request_model.dart';
import 'package:solarfusion/widgets/info_tile.dart';
import 'package:solarfusion/widgets/round_button.dart';
import '../controllers/request_controller.dart';

class PendingCard extends StatelessWidget {
  final RequestModel request;
  PendingCard({required this.request});

  final reqController = Get.find<RequestController>();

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
          // ── Card header ──────────────────────────────────────────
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
                // Place type icon + info
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: TColor.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    request.placeType == 'Factory'
                        ? Icons.factory_outlined
                        : Icons.home_outlined,
                    color: TColor.primary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.placeType,
                      style: TextStyle(
                        color: TColor.textDark,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      'Request #${request.id}',
                      style: TextStyle(
                        color: TColor.secondaryText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Pending badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        'Pending',
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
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
                Row(
                  children: [
                    InfoTIle(
                      icon: Icons.devices_other_outlined,
                      label: 'High Devices',
                      value: '${request.numberOfHighDevices}',
                    ),
                    InfoTIle(
                      icon: Icons.people_outline_rounded,
                      label: 'Residents',
                      value: '${request.numberOfHomeResidents}',
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    InfoTIle(
                      icon: Icons.roofing_outlined,
                      label: 'Roof Area',
                      value: '${request.roofArea} m²',
                    ),
                    InfoTIle(
                      icon: Icons.square_foot_outlined,
                      label: 'Place Area',
                      value: '${request.placeArea} m²',
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Address row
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
                        request.address,
                        style: TextStyle(
                          color: TColor.secondaryText,
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                Divider(color: TColor.uiVariant, height: 1),
                const SizedBox(height: 14),

                // ── Action buttons ───────────────────────────────
                Row(
                  children: [
                    // Reject button
                    Expanded(
                      child: GestureDetector(
                        onTap: reqController.isLoading.value
                            ? null
                            : _showReasonPopup,
                        child: Obx(
                          () => Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.07),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.red.withValues(alpha: 0.25),
                              ),
                            ),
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
                                        'Reject',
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
                    ),
                    const SizedBox(width: 10),
                    // Approve button
                    Expanded(
                      child: GestureDetector(
                        onTap: reqController.isLoading.value
                            ? null
                            : () {
                                reqController.sendAccept(request.id);
                              },
                        child: Obx(
                          () => Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(
                                255,
                                40,
                                72,
                                41,
                              ).withValues(alpha: 0.08),
                              border: Border.all(
                                color: const Color.fromARGB(255, 32, 57, 32),
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: reqController.isLoading.value
                                ? SizedBox(
                                    width: 10,
                                    height: 10,
                                    child: CircularProgressIndicator(
                                      color: const Color.fromARGB(
                                        255,
                                        35,
                                        61,
                                        36,
                                      ),
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.check_rounded,
                                        color: const Color.fromARGB(
                                          255,
                                          35,
                                          61,
                                          36,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Approve',
                                        style: TextStyle(
                                          color: const Color.fromARGB(
                                            255,
                                            35,
                                            61,
                                            36,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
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

  void _showReasonPopup() {
    Get.defaultDialog(
      title: "Action Required",
      middleText: "Please enter the reason below:",
      backgroundColor: Colors.white,
      content: Padding(
        padding: const EdgeInsets.all(10.0),
        child: TextField(
          controller: reqController.reasonController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Enter text here...",
          ),
        ),
      ),
      textConfirm: "SUBMIT",
      textCancel: "CANCEL",
      confirmTextColor: Colors.white,
      onConfirm: () {
        final reason = reqController.reasonController.text.trim();
        if (reason.isEmpty) {
          Get.snackbar(
            "Required",
            "Please provide a reason for rejection",
            snackPosition: SnackPosition.BOTTOM,
          );
          return;
        }
        reqController.sendreject(request.id, reason);
        Get.back();
      },
    );
  }
}
