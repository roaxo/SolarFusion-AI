import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/widgets/history_card.dart';
import 'package:solarfusion/widgets/pending_card.dart';
import 'package:solarfusion/widgets/tab_pill.dart';
import '../../controllers/request_controller.dart';

class PanelsOrderedScreen extends StatelessWidget {
  const PanelsOrderedScreen({super.key}); // Added const

  @override
  Widget build(BuildContext context) {
    final reqController = Get.find<RequestController>();
    final scrollController = ScrollController();
    final colorScheme = Theme.of(context).colorScheme;

    scrollController.addListener(() {
      final nearBottom =
          scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200;
      if (nearBottom) reqController.fetchRequests();
    });

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Column(
        children: [
          // ── FIXED TOP SECTION ─────────────────────────────────
          Container(
            padding: const EdgeInsets.only(bottom: 12),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 140,
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(36),
                      bottomRight: Radius.circular(36),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -70,
                  left: 24,
                  right: 24,
                  child: Obx(
                    () => Container(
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
                      child: Column(
                        children: [
                          Text(
                            'Panels Ordered',
                            style: TextStyle(
                              color: colorScheme.onSurface,
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 15),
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
                                  color: colorScheme.onSurface.withOpacity(0.7),
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                reqController.hasNextPage
                                    ? 'Scroll to load more'
                                    : 'All requests loaded',
                                style: TextStyle(
                                  color: colorScheme.primary,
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

          const SizedBox(height: 82),

          // ── SCROLLABLE CONTENT ────────────────────────────────
          Expanded(
            child: RefreshIndicator(
              color: colorScheme.primary,
              onRefresh: () => reqController.fetchRequests(isRefresh: true),
              child: CustomScrollView(
                controller: scrollController,
                slivers: [
                  // ── Empty state ──────────────────────────────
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
                                color: colorScheme.tertiary,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No requests yet',
                                style: TextStyle(
                                  color: colorScheme.onSurface,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Pull down to refresh',
                                style: TextStyle(
                                  color: colorScheme.tertiary,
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

                  // ── Cards ────────────────────────────────────
                  Obx(() {
                    final isPending = reqController.showPending.value;
                    final list = isPending
                        ? reqController.pendingList
                        : reqController.historyList;
                    return SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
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

                  // ── Bottom loader ─────────────────────────────
                  Obx(() {
                    if (reqController.isLoading.value) {
                      return SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                      );
                    }
                    if (!reqController.hasNextPage) {
                      return SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Divider(
                                  color: colorScheme.outlineVariant,
                                  indent: 40,
                                  endIndent: 12,
                                ),
                              ),
                              Text(
                                'You\'re all caught up',
                                style: TextStyle(
                                  color: colorScheme.tertiary,
                                  fontSize: 12,
                                ),
                              ),
                              Expanded(
                                child: Divider(
                                  color: colorScheme.outlineVariant,
                                  indent: 12,
                                  endIndent: 40,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    return const SliverToBoxAdapter(
                      child: SizedBox(height: 35),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
