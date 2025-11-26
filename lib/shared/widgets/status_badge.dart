import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

enum BadgeStatus { active, inactive, pending, expired, trial, hot, warm, cold }

class StatusBadge extends StatelessWidget {
  final BadgeStatus status;
  final String? customLabel;
  final bool compact;

  const StatusBadge({
    super.key,
    required this.status,
    this.customLabel,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getStatusConfig(status);
    
    return Container(
      padding: compact 
          ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
          : const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: config.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(compact ? 6 : 8),
        border: Border.all(
          color: config.color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: compact ? 6 : 8,
            height: compact ? 6 : 8,
            decoration: BoxDecoration(
              color: config.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            customLabel ?? config.label,
            style: TextStyle(
              color: config.color,
              fontSize: compact ? 10 : 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  _StatusConfig _getStatusConfig(BadgeStatus status) {
    switch (status) {
      case BadgeStatus.active:
        return _StatusConfig(
          label: 'ACTIVE',
          color: AppTheme.activeColor,
        );
      case BadgeStatus.inactive:
        return _StatusConfig(
          label: 'INACTIVE',
          color: AppTheme.inactiveColor,
        );
      case BadgeStatus.pending:
        return _StatusConfig(
          label: 'PENDING',
          color: AppTheme.pendingColor,
        );
      case BadgeStatus.expired:
        return _StatusConfig(
          label: 'EXPIRED',
          color: AppTheme.expiredColor,
        );
      case BadgeStatus.trial:
        return _StatusConfig(
          label: 'TRIAL',
          color: AppTheme.infoColor,
        );
      case BadgeStatus.hot:
        return _StatusConfig(
          label: 'HOT',
          color: AppTheme.errorColor,
        );
      case BadgeStatus.warm:
        return _StatusConfig(
          label: 'WARM',
          color: AppTheme.warningColor,
        );
      case BadgeStatus.cold:
        return _StatusConfig(
          label: 'COLD',
          color: AppTheme.infoColor,
        );
    }
  }
}

class _StatusConfig {
  final String label;
  final Color color;

  _StatusConfig({
    required this.label,
    required this.color,
  });
}

