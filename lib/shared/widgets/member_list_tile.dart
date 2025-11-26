import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'status_badge.dart';

class MemberListTile extends StatelessWidget {
  final String name;
  final String membershipType;
  final String? expiryDate;
  final String? photoUrl;
  final BadgeStatus status;
  final VoidCallback onTap;
  final bool showPaymentDue;

  const MemberListTile({
    super.key,
    required this.name,
    required this.membershipType,
    this.expiryDate,
    this.photoUrl,
    required this.status,
    required this.onTap,
    this.showPaymentDue = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark 
                ? AppTheme.darkBorder.withOpacity(0.3) 
                : AppTheme.lightBorder.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // Avatar
            CircleAvatar(
              radius: 28,
              backgroundColor: AppTheme.primaryLightColor.withOpacity(0.1),
              backgroundImage: photoUrl != null ? NetworkImage(photoUrl!) : null,
              child: photoUrl == null
                  ? Text(
                      name[0].toUpperCase(),
                      style: TextStyle(
                        color: AppTheme.primaryLightColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            // Member Info
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.card_membership,
                        size: 14,
                        color: isDark 
                            ? AppTheme.textSecondaryDark 
                            : AppTheme.textSecondaryLight,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          membershipType,
                          style: theme.textTheme.bodySmall?.copyWith(
                                color: isDark 
                                    ? AppTheme.textSecondaryDark 
                                    : AppTheme.textSecondaryLight,
                              ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (expiryDate != null) ...[
                        const SizedBox(width: 8),
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: isDark 
                              ? AppTheme.textTertiaryDark 
                              : AppTheme.textTertiaryLight,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            expiryDate!,
                            style: theme.textTheme.bodySmall?.copyWith(
                                  color: isDark 
                                      ? AppTheme.textTertiaryDark 
                                      : AppTheme.textTertiaryLight,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            // Status Badge
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                StatusBadge(status: status, compact: true),
                if (showPaymentDue) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.warningColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          size: 12,
                          color: AppTheme.warningColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Due',
                          style: TextStyle(
                            color: AppTheme.warningColor,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

