import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:solarfusion/widgets/tab_pill.dart';
import '../../controllers/request_controller.dart';
import '../../common/Tcolor.dart';
import '../../models/request_model.dart';

class PastRequestsScreen extends StatelessWidget {
  const PastRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reqController = Get.find<RequestController>();
    final scrollController = ScrollController();

    // Trigger fetchRequests when user scrolls near the bottom
    scrollController.addListener(() {
      final nearBottom =
          scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200;
      if (nearBottom) reqController.fetchRequests();
    });

    return Scaffold(
      body: RefreshIndicator(
        color: TColor.primary,
        onRefresh: () => reqController.fetchRequests(isRefresh: true),
        child: CustomScrollView(
          controller: scrollController,
          slivers: [
            SliverToBoxAdapter(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 160,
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
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => Get.back(),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: TColor.white.withValues(
                                        alpha: 0.2,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.arrow_back_ios_new,
                                      color: TColor.white,
                                      size: 18,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  'Solar Panel Requests',
                                  style: TextStyle(
                                    color: TColor.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                // Refresh button
                                GestureDetector(
                                  onTap: () => reqController.fetchRequests(
                                    isRefresh: true,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: TColor.white.withValues(
                                        alpha: 0.2,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.refresh_rounded,
                                      color: TColor.white,
                                      size: 18,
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
                  // Status pill
                  Positioned(
                    bottom: -40,
                    left: 24,
                    right: 24,
                    child: Obx(
                      () => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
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
                        child: Column(
                          children: [
                            
                            Row(
                              children: [
                                TabPill(
                                  label: 'Pending',
                                  icon: Icons.hourglass_top_rounded,
                                  isActive: reqController.showPending.value,
                                  onTap: () => reqController.switchTab(true),
                                ),
                                TabPill(
                                  label: 'History',
                                  icon: Icons.check_circle_outline_rounded,
                                  isActive: !reqController.showPending.value,
                                  onTap: () => reqController.switchTab(false),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10,),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${reqController.requestList.length} Orders - ',
                                  style: TextStyle(
                                    color: TColor.textDark,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  reqController.hasNextPage
                                      ? 'Scroll down to load more'
                                      : 'All requests loaded',
                                  style: TextStyle(
                                    color: TColor.primary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),


                          ],
                        ),
                      ),

                    ),
                  ),

                
                ],
              ),
            ),

            // ── Empty state ────────────────────────────────────────
            Obx(() {
              if (!reqController.isLoading.value &&
                  reqController.requestList.isEmpty) {
                return SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        
                        Icon(
                          Icons.inbox_outlined,
                          size: 64,
                          color: TColor.placeholder,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No requests yet',
                          style: TextStyle(
                            color: TColor.textDark,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Pull down to refresh',
                          style: TextStyle(
                            color: TColor.secondaryText,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return const SliverToBoxAdapter(child: SizedBox.shrink());
            }),

            

            // ── Request cards ──────────────────────────────────────
            Obx(
              () => SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 70, 20, 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) =>
                        _RequestCard(request: reqController.requestList[i]),
                    childCount: reqController.requestList.length,
                  ),
                ),
              ),
            ),

            // ── Bottom loader / end indicator ──────────────────────
            Obx(() {
              if (reqController.isLoading.value) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: CircularProgressIndicator(color: TColor.primary),
                    ),
                  ),
                );
              }
              if (!reqController.hasNextPage &&
                  reqController.requestList.isNotEmpty) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Divider(
                            color: TColor.uiVariant,
                            indent: 40,
                            endIndent: 12,
                          ),
                        ),
                        Text(
                          'You\'re all caught up',
                          style: TextStyle(
                            color: TColor.placeholder,
                            fontSize: 12,
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: TColor.uiVariant,
                            indent: 12,
                            endIndent: 40,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return const SliverToBoxAdapter(child: SizedBox(height: 35));
            }),
          ],
        ),
      ),
    );
  }
}

// ── Request Card ───────────────────────────────────────────────────
class _RequestCard extends StatelessWidget {
  final RequestModel request;
  const _RequestCard({required this.request});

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
                    _InfoTile(
                      icon: Icons.devices_other_outlined,
                      label: 'High Devices',
                      value: '${request.numberOfHighDevices}',
                    ),
                    _InfoTile(
                      icon: Icons.people_outline_rounded,
                      label: 'Residents',
                      value: '${request.numberOfHomeResidents}',
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _InfoTile(
                      icon: Icons.roofing_outlined,
                      label: 'Roof Area',
                      value: '${request.roofArea} m²',
                    ),
                    _InfoTile(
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

// ── Info tile ──────────────────────────────────────────────────────
class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 14, color: TColor.primary),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(color: TColor.placeholder, fontSize: 11),
              ),
              Text(
                value,
                style: TextStyle(
                  color: TColor.textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
