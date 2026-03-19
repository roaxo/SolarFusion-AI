import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:solarfusion/common/Tcolor.dart';
import 'package:solarfusion/models/request_model.dart';
import 'package:solarfusion/widgets/info_tile.dart';

class HistoryCard extends StatelessWidget {
  final RequestModel request;
  const HistoryCard({required this.request});

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(request.requestStatus);

    return Container(
      margin: const EdgeInsets.only( bottom: 14),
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
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        request.requestStatus,
                        style: TextStyle(
                          color: statusColor,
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
            padding: const EdgeInsets.all(16),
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
                const SizedBox(height: 12),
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
                if (request.approvedDate != null) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        size: 14,
                        color: Colors.green[600],
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Approved on ${DateFormat('MMM d, yyyy').format(request.approvedDate!)}',
                        style: TextStyle(
                          color: Colors.green[600],
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.blueGrey;
    }
  }
}
