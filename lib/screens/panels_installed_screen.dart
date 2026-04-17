import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/widgets/panel_card.dart';

class PanelsInstalledScreen extends StatelessWidget {
  const PanelsInstalledScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final panelController = Get.find<PanelController>();
    final scrollController = ScrollController();
    final colorScheme = Theme.of(context).colorScheme;

    scrollController.addListener(() {
      final nearBottom =
          scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200;
      if (nearBottom) panelController.fetchPanels();
    });

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Column(
        children: [
          Stack(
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
                child: Align(
                                        alignment: Alignment.topLeft,

                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Panels Installed',
                            style: TextStyle(
                              color: colorScheme.onPrimary,
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          _headerAction(
                            context,
                            icon: Icons.refresh_rounded,
                            onTap: () =>
                                panelController.fetchPanels(isRefresh: true),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
                    
              // ── Floating status pill ─────────────────────
              Positioned(
                bottom: -18,
                left: 24,
                right: 24,
                child: Obx(
                  () => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: panelController.hasNextPg.value
                                ? Colors.orange
                                : Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '${panelController.panelList.length} Units Active - Scroll to load more',
                          style: TextStyle(
                            color: colorScheme.primary,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // 18 (pill offset) + pill height ~44 + 12 shadow room
          const SizedBox(height: 50),

          // ── SCROLLABLE CONTENT ─────────────────────────────────
          Expanded(
            child: RefreshIndicator(
              color: colorScheme.primary,
              onRefresh: () => panelController.fetchPanels(isRefresh: true),
              child: CustomScrollView(
                controller: scrollController,
                slivers: [
                  // ── Empty state ──────────────────────────────
                  Obx(() {
                    if (!panelController.isLoading.value &&
                        panelController.panelList.isEmpty) {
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
                                'No panels yet',
                                style: TextStyle(
                                  color: colorScheme.onSurface,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    return const SliverToBoxAdapter(child: SizedBox.shrink());
                  }),

                  // ── Panel cards ──────────────────────────────
                  Obx(
                    () => SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (_, i) =>
                              PanelCard(panel: panelController.panelList[i]),
                          childCount: panelController.panelList.length,
                        ),
                      ),
                    ),
                  ),

                  // ── Bottom loader ────────────────────────────
                  Obx(() {
                    if (panelController.isLoading.value) {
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
                    return const SliverToBoxAdapter(child: SizedBox(height: 40));
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerAction(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: colorScheme.onPrimary.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: colorScheme.onPrimary, size: 18),
      ),
    );
  }
}