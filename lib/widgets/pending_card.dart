import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/models/request_model.dart';
import 'package:solarfusion/widgets/info_tile.dart';
import '../controllers/request_controller.dart';

class PendingCard extends StatelessWidget {
  final RequestModel request;
  PendingCard({super.key, required this.request}); // Added super.key

  final reqController = Get.find<RequestController>();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
          // ── Card header ─────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: colorScheme.primary.withOpacity(0.06),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    request.placeType == 'Factory'
                        ? Icons.factory_outlined
                        : Icons.home_outlined,
                    color: colorScheme.primary,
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
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      'Request #${request.id}',
                      style: TextStyle(
                        color: colorScheme.onSurface.withOpacity(0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Pending badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.12),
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
                    InfoTile(icon: Icons.devices_other_outlined, label: 'High Devices', value: '${request.numberOfHighDevices}'),
                    InfoTile(icon: Icons.people_outline_rounded, label: 'Residents', value: '${request.numberOfHomeResidents}'),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    InfoTile(icon: Icons.roofing_outlined, label: 'Roof Area', value: '${request.roofArea} m²'),
                    InfoTile(icon: Icons.square_foot_outlined, label: 'Place Area', value: '${request.placeArea} m²'),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 14, color: colorScheme.primary),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        request.address,
                        style: TextStyle(color: colorScheme.onSurface.withOpacity(0.6), fontSize: 13),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Divider(color: colorScheme.outlineVariant, height: 1),
                const SizedBox(height: 14),

                // ── Action buttons ───────────────────────────────
                Obx(() => Row(
                  children: [
                    // Reject button
                    Expanded(
                      child: _cardButton(
                        label: 'Reject',
                        icon: Icons.close_rounded,
                        color: colorScheme.error,
                        onTap: reqController.isLoading.value ? null : () => _showReasonPopup(context),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Approve button
                    Expanded(
                      child: _cardButton(
                        label: 'Approve',
                        icon: Icons.check_rounded,
                        color: Colors.green[600]!, // Green fits "Approve" best
                        isLoading: reqController.isLoading.value,
                        onTap: reqController.isLoading.value ? null : () => reqController.sendAccept(request.id),
                      ),
                    ),
                  ],
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback? onTap,
    bool isLoading = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: isLoading
            ? Center(child: SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2, color: color)))
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: color, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ],
              ),
      ),
    );
  }

void _showReasonPopup(BuildContext context) {
  final colorScheme = Theme.of(context).colorScheme;

  Get.bottomSheet(
    isScrollControlled: true,
    Container(
      padding: EdgeInsets.fromLTRB(24, 20, 24, MediaQuery.of(context).viewInsets.bottom + 24),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 25),
          
          // Header Icon
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.error.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.assignment_late_rounded, color: colorScheme.error, size: 30),
          ),
          const SizedBox(height: 15),
          
          Text(
            "Reject Request",
            style: TextStyle(
              color: colorScheme.onSurface,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Please provide a reason for rejecting this solar request. This will be sent to the user.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: colorScheme.onSurface.withOpacity(0.6),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 25),
          
          // Styled TextField
          TextField(
            controller: reqController.reasonController,
            maxLines: 3,
            style: TextStyle(color: colorScheme.onSurface),
            decoration: InputDecoration(
              hintText: "Reason for rejection (e.g., Insufficient roof area...)",
              hintStyle: TextStyle(color: colorScheme.tertiary.withOpacity(0.5)),
              filled: true,
              fillColor: colorScheme.primary.withOpacity(0.03),
              contentPadding: const EdgeInsets.all(16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: colorScheme.outlineVariant),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: colorScheme.error, width: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 25),
          
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Get.back(),
                  child: Text(
                    "Cancel",
                    style: TextStyle(color: colorScheme.tertiary, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.error,
                    foregroundColor: colorScheme.onError,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    final reason = reqController.reasonController.text.trim();
                    if (reason.isEmpty) {
                      Get.snackbar(
                        "Required", 
                        "Please provide a reason",
                        backgroundColor: colorScheme.error,
                        colorText: colorScheme.onError,
                      );
                      return;
                    }
                    reqController.sendreject(request.id, reason);
                    Get.back();
                  },
                  child: const Text("Confirm Rejection"),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
}