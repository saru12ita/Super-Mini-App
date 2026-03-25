import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:super_app/Provider/Mini_App_Provider.dart';
import 'package:super_app/Screens/Manage_App_Screen.dart';
import 'package:super_app/Screens/Mini_App.dart';
import 'package:super_app/Theme/AppTheme.dart';
import 'package:super_app/Widgets/Category_Filter_Row.dart';
import 'package:super_app/Widgets/Launcher_Search_Bar.dart';
import 'package:super_app/Widgets/Mini_App_Detail_Sheet.dart'
    show MiniAppDetailSheet;
import 'package:super_app/Widgets/Mini_App_Grid_Items.dart';
import 'package:super_app/Widgets/Mini_App_List_Tile.dart';
import 'package:super_app/Widgets/New_Apps_Banner.dart';
import 'package:super_app/Widgets/Section_header.dart';

class MiniAppsLauncherScreen extends StatefulWidget {
  final void Function(MiniApp app) onOpenApp;

  const MiniAppsLauncherScreen({super.key, required this.onOpenApp});

  @override
  State<MiniAppsLauncherScreen> createState() => _MiniAppsLauncherScreenState();
}

class _MiniAppsLauncherScreenState extends State<MiniAppsLauncherScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _handleAppTap(BuildContext context, MiniApp app) {
    final provider = context.read<MiniAppsProvider>();
    MiniAppDetailSheet.show(
      context,
      app: app,
      onTogglePin: () => provider.togglePin(app.id),
      onOpen: () {
        provider.recordUsage(app.id);
        widget.onOpenApp(app);
      },
    );
  }

  void _handleAppOpen(BuildContext context, MiniApp app) {
    final provider = context.read<MiniAppsProvider>();
    provider.recordUsage(app.id);
    widget.onOpenApp(app);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MiniAppsProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: AppTheme.bgPage,
          body: NestedScrollView(
            controller: _scrollController,
            headerSliverBuilder: (_, innerBoxIsScrolled) => [
              // ── App bar ───────────────────────────────────────────────────
              SliverAppBar(
                pinned: true,
                floating: true,
                backgroundColor: AppTheme.bgAppBar,
                foregroundColor: Colors.white,
                title: const Text('Mini Apps'),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.tune_rounded, size: 22),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChangeNotifierProvider.value(
                          value: provider,
                          child: const ManageAppsScreen(),
                        ),
                      ),
                    ),
                    tooltip: 'Manage',
                  ),
                ],
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(50),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                    child: LauncherSearchBar(
                      controller: _searchController,
                      onChanged: provider.setSearchQuery,
                      onClear: provider.clearSearch,
                    ),
                  ),
                ),
              ),

              // ── Category chips ────────────────────────────────────────────
              if (!provider.isSearching)
                SliverPersistentHeader(
                  pinned: false,
                  delegate: _CategoryBarDelegate(
                    child: Container(
                      color: AppTheme.bgPage,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: CategoryFilterRow(
                        selected: provider.selectedCategory,
                        onSelect: provider.setCategory,
                      ),
                    ),
                  ),
                ),
            ],
            body: provider.isSearching
                ? _SearchResultsView(
                    apps: provider.filteredApps,
                    onTap: (app) => _handleAppTap(context, app),
                  )
                : _HomeView(
                    provider: provider,
                    onAppTap: (app) => _handleAppTap(context, app),
                    onAppOpen: (app) => _handleAppOpen(context, app),
                  ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

// ─── Home view (pinned + recent + new + all) ──────────────────────────────────

class _HomeView extends StatelessWidget {
  final MiniAppsProvider provider;
  final ValueChanged<MiniApp> onAppTap;
  final ValueChanged<MiniApp> onAppOpen;

  const _HomeView({
    required this.provider,
    required this.onAppTap,
    required this.onAppOpen,
  });

  @override
  Widget build(BuildContext context) {
    final category = provider.selectedCategory;
    final isFiltered = category != MiniAppCategory.all;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),

          // When category is selected — show filtered list
          if (isFiltered) ...[
            _CategoryListSection(apps: provider.filteredApps, onTap: onAppTap),
          ] else ...[
            // ── Pinned grid ───────────────────────────────────────────────
            if (provider.pinnedApps.isNotEmpty) ...[
              SectionHeader(
                title: 'Pinned',
                actionLabel: 'Manage',
                onAction: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChangeNotifierProvider.value(
                      value: provider,
                      child: const ManageAppsScreen(),
                    ),
                  ),
                ),
              ),
              _PinnedGrid(apps: provider.pinnedApps, onTap: onAppTap),
              const SizedBox(height: 20),
            ],

            // ── Recently used ─────────────────────────────────────────────
            if (provider.recentApps.isNotEmpty) ...[
              SectionHeader(
                title: 'Recently used',
                actionLabel: 'See all',
                onAction: () {},
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  border: Border.all(color: AppTheme.border, width: 0.5),
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: provider.recentApps.length,
                  itemBuilder: (_, i) {
                    final app = provider.recentApps[i];
                    return MiniAppListTile(
                      app: app,
                      onTap: () => onAppTap(app),
                      isLast: i == provider.recentApps.length - 1,
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],

            // ── New apps banner ───────────────────────────────────────────
            if (provider.newApps.isNotEmpty) ...[
              const SectionHeader(title: 'New arrivals'),
              NewAppsBanner(apps: provider.newApps, onTap: onAppTap),
              const SizedBox(height: 20),
            ],

            // ── All apps by category ──────────────────────────────────────
            const SectionHeader(title: 'All apps'),
            ...provider.appsByCategory.entries.map((entry) {
              return _CategorySection(
                category: entry.key,
                apps: entry.value,
                onTap: onAppTap,
              );
            }),
          ],
        ],
      ),
    );
  }
}

// ─── Pinned grid ──────────────────────────────────────────────────────────────

class _PinnedGrid extends StatelessWidget {
  final List<MiniApp> apps;
  final ValueChanged<MiniApp> onTap;

  const _PinnedGrid({required this.apps, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(color: AppTheme.border, width: 0.5),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 16,
          crossAxisSpacing: 4,
          childAspectRatio: 0.75,
        ),
        itemCount: apps.length,
        itemBuilder: (_, i) =>
            MiniAppGridItem(app: apps[i], onTap: () => onTap(apps[i])),
      ),
    );
  }
}

//  Category section (collapsed list)

class _CategorySection extends StatelessWidget {
  final MiniAppCategory category;
  final List<MiniApp> apps;
  final ValueChanged<MiniApp> onTap;

  const _CategorySection({
    required this.category,
    required this.apps,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(category.icon, size: 12, color: AppTheme.primary),
                ),
                const SizedBox(width: 7),
                Text(
                  category.label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${apps.length}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              border: Border.all(color: AppTheme.border, width: 0.5),
            ),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: apps.length,
              itemBuilder: (_, i) => MiniAppListTile(
                app: apps[i],
                onTap: () => onTap(apps[i]),
                showCategory: false,
                isLast: i == apps.length - 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Filtered category list (when chip selected) ──────────────────────────────

class _CategoryListSection extends StatelessWidget {
  final List<MiniApp> apps;
  final ValueChanged<MiniApp> onTap;

  const _CategoryListSection({required this.apps, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (apps.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Text(
            'No apps in this category',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ),
      );
    }
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.border, width: 0.5),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: apps.length,
        itemBuilder: (_, i) => MiniAppListTile(
          app: apps[i],
          onTap: () => onTap(apps[i]),
          showCategory: false,
          isLast: i == apps.length - 1,
        ),
      ),
    );
  }
}

// ─── Search results view ──────────────────────────────────────────────────────

class _SearchResultsView extends StatelessWidget {
  final List<MiniApp> apps;
  final ValueChanged<MiniApp> onTap;

  const _SearchResultsView({required this.apps, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (apps.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.search_off_rounded,
              size: 52,
              color: AppTheme.textTertiary,
            ),
            SizedBox(height: 14),
            Text(
              'No mini apps found',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Try a different search term',
              style: TextStyle(fontSize: 13, color: AppTheme.textTertiary),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Text(
            '${apps.length} result${apps.length == 1 ? '' : 's'}',
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              border: Border.all(color: AppTheme.border, width: 0.5),
            ),
            child: ListView.builder(
              itemCount: apps.length,
              itemBuilder: (_, i) => MiniAppListTile(
                app: apps[i],
                onTap: () => onTap(apps[i]),
                showCategory: true,
                isLast: i == apps.length - 1,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// ─── Sliver delegate for the category bar ─────────────────────────────────────

class _CategoryBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _CategoryBarDelegate({required this.child});

  @override
  double get minExtent => 56;
  @override
  double get maxExtent => 56;

  @override
  Widget build(_, double shrinkOffset, bool overlapsContent) => child;

  @override
  bool shouldRebuild(_CategoryBarDelegate old) => old.child != child;
}
