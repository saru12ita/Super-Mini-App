import 'package:flutter/material.dart';
import 'package:super_app/Screens/Mini_App.dart';
import 'package:super_app/Theme/AppTheme.dart';

class MiniAppListTile extends StatelessWidget {
  final MiniApp app;
  final VoidCallback onTap;
  final bool showCategory;
  final bool isLast;

  const MiniAppListTile({
    super.key,
    required this.app,
    required this.onTap,
    this.showCategory = true,
    this.isLast = false,
  });

  String _timeAgo(DateTime? time) {
    if (time == null) return app.category.label;
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'yesterday';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                // Icon
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: app.iconBackground,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: Colors.black.withOpacity(0.06),
                      width: 0.5,
                    ),
                  ),
                  child: Icon(app.icon, size: 22, color: app.iconColor),
                ),
                const SizedBox(width: 12),

                // Text info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            app.name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          if (app.isOfficial) ...[
                            const SizedBox(width: 4),
                            Container(
                              width: 14,
                              height: 14,
                              decoration: const BoxDecoration(
                                color: AppTheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 8,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        showCategory
                            ? '${app.category.label} · ${_timeAgo(app.lastUsed)}'
                            : app.description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Rating + arrow
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 12,
                          color: Color(0xFFFF9500),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          app.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppTheme.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 16,
                      color: AppTheme.textTertiary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (!isLast)
          Divider(
            height: 0,
            indent: 70,
            thickness: 0.5,
            color: AppTheme.border,
          ),
      ],
    );
  }
}
