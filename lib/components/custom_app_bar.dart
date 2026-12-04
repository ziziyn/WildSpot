import 'package:flutter/material.dart';

import 'user_avatar.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  Enum: Active-page identifiers for M3 State-Layer icon toggle
// ─────────────────────────────────────────────────────────────────────────────

enum AppBarActivePage { notifications, settings, helps, none }

// ─────────────────────────────────────────────────────────────────────────────
//  CustomAppBar
// ─────────────────────────────────────────────────────────────────────────────

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.onSearchTap,
    this.onNotificationTap,
    this.onSettingsTap,
    this.onHelpTap,
    this.onProfileTap,
    this.hasUnreadNotifications = true,
    this.activePage = AppBarActivePage.none,
  });

  final String title;
  final VoidCallback? onSearchTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onSettingsTap;
  final VoidCallback? onHelpTap;
  final VoidCallback? onProfileTap;

  final bool hasUnreadNotifications;
  final AppBarActivePage activePage;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      actions: [
        if (onSearchTap != null)
          IconButton(
            onPressed: onSearchTap,
            tooltip: 'Search',
            icon: const Icon(Icons.search),
          ),

        _NotificationButton(
          onTap: onNotificationTap,
          hasUnread: hasUnreadNotifications,
          isActive: activePage == AppBarActivePage.notifications,
        ),

        _SettingsButton(
          onTap: onSettingsTap,
          isActive: activePage == AppBarActivePage.settings,
        ),

        // Help Center
        _HelpButton(
          onTap: onHelpTap,
          isActive: activePage == AppBarActivePage.helps,
        ),

        _ProfileButton(onTap: onProfileTap),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  Private sub-widgets
// ─────────────────────────────────────────────────────────────────────────────

/// Notification bell with an optional M3 Badge dot.
class _NotificationButton extends StatelessWidget {
  const _NotificationButton({
    required this.onTap,
    required this.hasUnread,
    required this.isActive,
  });

  final VoidCallback? onTap;
  final bool hasUnread;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final iconData = isActive
        ? Icons.notifications
        : Icons.notifications_none_outlined;

    final iconWidget = Badge(
      isLabelVisible: hasUnread,
      backgroundColor: Theme.of(context).colorScheme.error,
      smallSize: 8,
      child: Icon(iconData),
    );

    return IconButton(
      onPressed: onTap,
      tooltip: 'Notifications',
      icon: iconWidget,
    );
  }
}

/// Settings gear icon.
class _SettingsButton extends StatelessWidget {
  const _SettingsButton({required this.onTap, required this.isActive});

  final VoidCallback? onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final icon = isActive ? Icons.settings : Icons.settings_outlined;

    return IconButton(onPressed: onTap, tooltip: 'Settings', icon: Icon(icon));
  }
}

/// Help Center icon.
class _HelpButton extends StatelessWidget {
  const _HelpButton({required this.onTap, required this.isActive});

  final VoidCallback? onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final icon = isActive ? Icons.help : Icons.help_outline;

    return IconButton(
      onPressed: onTap,
      tooltip: 'Help Center',
      icon: Icon(icon),
    );
  }
}

/// Profile avatar button.
class _ProfileButton extends StatelessWidget {
  const _ProfileButton({required this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      tooltip: 'Profile',
      icon: ExcludeSemantics(
        child: const UserAvatar(size: UserAvatarSize.small),
      ),
    );
  }
}
