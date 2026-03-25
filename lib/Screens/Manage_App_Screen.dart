import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:super_app/Provider/Mini_App_Provider.dart';
import 'package:super_app/Screens/Mini_App.dart';
import 'package:super_app/Theme/AppTheme.dart';

class ManageAppsScreen extends StatelessWidget {
  const ManageAppsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPage,
      appBar: AppBar(
        title: const Text('Manage Mini Apps'),
        backgroundColor: AppTheme.bgAppBar,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Done',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Consumer<MiniAppsProvider>(
        builder: (_, provider, __) {
          final pinned = provider.pinnedApps;
          final unpinned = provider.allApps.where((a) => !a.isPinned).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.only(top: 20, bottom: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info banner
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    border: Border.all(
                      color: AppTheme.primary.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    children: const [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 16,
                        color: AppTheme.primary,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Pinned apps appear in the grid. Drag to reorder.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Pinned section with drag reorder
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: Text(
                    'PINNED (${pinned.length})',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                if (pinned.isEmpty)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    ),
                    child: const Center(
                      child: Text(
                        'No pinned apps. Pin apps below to see them in the grid.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      border: Border.all(color: AppTheme.border, width: 0.5),
                    ),
                    child: ReorderableListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: pinned.length,
                      onReorder: provider.reorderPinned,
                      itemBuilder: (_, i) {
                        final app = pinned[i];
                        return _ManageRow(
                          key: ValueKey(app.id),
                          app: app,
                          isPinned: true,
                          isLast: i == pinned.length - 1,
                          onToggle: () => provider.togglePin(app.id),
                          showDragHandle: true,
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 24),

                // Unpinned section
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: Text(
                    'ALL APPS (${unpinned.length})',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                      letterSpacing: 0.5,
                    ),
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
                    itemCount: unpinned.length,
                    itemBuilder: (_, i) => _ManageRow(
                      key: ValueKey(unpinned[i].id),
                      app: unpinned[i],
                      isPinned: false,
                      isLast: i == unpinned.length - 1,
                      onToggle: () => provider.togglePin(unpinned[i].id),
                      showDragHandle: false,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ManageRow extends StatelessWidget {
  final MiniApp app;
  final bool isPinned;
  final bool isLast;
  final bool showDragHandle;
  final VoidCallback onToggle;

  const _ManageRow({
    super.key,
    required this.app,
    required this.isPinned,
    required this.isLast,
    required this.onToggle,
    required this.showDragHandle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 2,
          ),
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: app.iconBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(app.icon, size: 20, color: app.iconColor),
          ),
          title: Text(
            app.name,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          subtitle: Text(
            app.category.label,
            style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: onToggle,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: isPinned ? AppTheme.primary : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isPinned ? AppTheme.primary : AppTheme.border,
                      width: 1.5,
                    ),
                  ),
                  child: isPinned
                      ? const Icon(
                          Icons.remove_rounded,
                          color: Colors.white,
                          size: 14,
                        )
                      : const Icon(
                          Icons.add_rounded,
                          color: AppTheme.textSecondary,
                          size: 14,
                        ),
                ),
              ),
              if (showDragHandle) ...[
                const SizedBox(width: 8),
                const Icon(
                  Icons.drag_handle_rounded,
                  color: AppTheme.textTertiary,
                  size: 20,
                ),
              ],
            ],
          ),
        ),
        if (!isLast)
          const Divider(
            height: 0,
            indent: 68,
            thickness: 0.5,
            color: AppTheme.border,
          ),
      ],
    );
  }
}
