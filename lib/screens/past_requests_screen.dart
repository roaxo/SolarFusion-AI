import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:solarfusion/widgets/history_card.dart';
import 'package:solarfusion/widgets/pending_card.dart';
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

                            const SizedBox(height: 15),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${reqController.pendingList.length} Orders - ',
                                  style: TextStyle(
                                    color: TColor.textDark,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  reqController.hasNextPage
                                      ? 'Scroll to load more'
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
              final list = reqController.showPending.value
                  ? reqController.pendingList
                  : reqController.historyList;
              if (!reqController.isLoading.value && list.isEmpty) {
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
            Obx(() {
              final isPending = reqController.showPending.value;
              final list = isPending
                  ? reqController.pendingList
                  : reqController.historyList;

              return SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 70, 20, 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => isPending
                        ? PendingCard(request: list[i])
                        : HistoryCard(request: list[i]),
                    childCount: list.length,
                  ),
                ),
              );
            }),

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
                  reqController.pendingList.isNotEmpty) {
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

// ── Info tile ──────────────────────────────────────────────────────
