import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/widgets/panel_card.dart';

class PanelScreen extends StatelessWidget {
  const PanelScreen({super.key});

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
      body: RefreshIndicator(
        color: colorScheme.primary,
        onRefresh: () => panelController.fetchPanels(isRefresh: true),
        child: CustomScrollView(
          controller: scrollController,
          slivers: [
            SliverToBoxAdapter(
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
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                _headerAction(
                                  context,
                                  icon: Icons.arrow_back_ios_new,
                                  onTap: () => Get.back(),
                                ),
                                const Spacer(),
                                Text(
                                  'Panels Installed',
                                  style: TextStyle(
                                    color: colorScheme.onPrimary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                _headerAction(
                                  context,
                                  icon: Icons.refresh_rounded,
                                  onTap: () => panelController.fetchPanels(isRefresh: true),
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
                              color: colorScheme.primary.withOpacity(0.8),
                              blurRadius: 12,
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
                              panelController.hasNextPg.value
                                  ? 'Scroll to load more'
                                  : '${panelController.panelList.length} Units Active',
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
            ),

            // ── Empty state ────────────────────────────────────────
            Obx(() {
              if (!panelController.isLoading.value && panelController.panelList.isEmpty) {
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

            Obx(
              () => SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 40, 20, 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => PanelCard(panel: panelController.panelList[i]),
                    childCount: panelController.panelList.length,
                  ),
                ),
              ),
            ),

            Obx(() {
              if (panelController.isLoading.value) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: CircularProgressIndicator(color: colorScheme.primary),
                    ),
                  ),
                );
              }
              return const SliverToBoxAdapter(child: SizedBox(height: 40));
            }),
          ],
        ),
      ),
    );
  }

  Widget _headerAction(BuildContext context, {required IconData icon, required VoidCallback onTap}) {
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