import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/widgets/panel_card.dart';
import '../../common/Tcolor.dart';

class PanelScreen extends StatelessWidget {
  const PanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final panelCpntroller = Get.find<PanelController>();
    final scrollController = ScrollController();

    scrollController.addListener(() {
      final nearBottom =
          scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200;
      if (nearBottom) panelCpntroller.fetchPanels();
    });

    return Scaffold(
      backgroundColor: TColor.uiSecondary,
      body: RefreshIndicator(
        color: TColor.primary,
        onRefresh: () => panelCpntroller.fetchPanels(isRefresh: true),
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
                                  'My Panels',
                                  style: TextStyle(
                                    color: TColor.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                // Refresh button
                                GestureDetector(
                                  onTap: () => panelCpntroller.fetchPanels(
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
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: TColor.white.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Icon(
                                    Icons.list_alt_rounded,
                                    color: TColor.white,
                                    size: 26,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Panels Installed',
                                      style: TextStyle(
                                        color: TColor.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                  ],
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
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: panelCpntroller.hasNextPg.value
                                    ? Colors.orange
                                    : Colors.green,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Obx(
                              () => Text(
                                panelCpntroller.hasNextPg.value
                                    ? 'Scroll down to load more'
                                    : '${panelCpntroller.panelList.length} loaded · pull to refresh',

                                style: TextStyle(
                                  color: TColor.primary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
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
              if (!panelCpntroller.isLoading.value &&
                  panelCpntroller.panelList.isEmpty) {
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
                          'No panels yet',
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

            Obx(
              () => SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 40, 20, 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => PanelCard(panel: panelCpntroller.panelList[i]),
                    childCount: panelCpntroller.panelList.length,
                  ),
                ),
              ),
            ),

            // ── Bottom loader / end indicator ──────────────────────
            Obx(() {
              if (panelCpntroller.isLoading.value) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: CircularProgressIndicator(color: TColor.primary),
                    ),
                  ),
                );
              }
              if (!panelCpntroller.hasNextPg.value &&
                  panelCpntroller.panelList.isNotEmpty) {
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
              return const SliverToBoxAdapter(child: SizedBox(height: 24));
            }),
          ],
        ),
      ),
    );
  }
}
