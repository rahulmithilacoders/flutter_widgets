import 'package:flutter/material.dart';

enum AvatarSize { small, medium, large, extraLarge }

class ProfileAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? initials;
  final AvatarSize size;
  final double? customSize;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback? onTap;
  final bool showBorder;
  final Color? borderColor;
  final double borderWidth;
  final bool showOnlineIndicator;
  final bool isOnline;
  final IconData? placeholderIcon;
  final Widget? badge;

  const ProfileAvatar({
    super.key,
    this.imageUrl,
    this.initials,
    this.size = AvatarSize.medium,
    this.customSize,
    this.backgroundColor,
    this.textColor,
    this.onTap,
    this.showBorder = false,
    this.borderColor,
    this.borderWidth = 2.0,
    this.showOnlineIndicator = false,
    this.isOnline = false,
    this.placeholderIcon,
    this.badge,
  });

  double _getSize() {
    if (customSize != null) return customSize!;
    
    switch (size) {
      case AvatarSize.small:
        return 32.0;
      case AvatarSize.medium:
        return 48.0;
      case AvatarSize.large:
        return 64.0;
      case AvatarSize.extraLarge:
        return 96.0;
    }
  }

  double _getFontSize() {
    final avatarSize = _getSize();
    return avatarSize * 0.35;
  }

  double _getOnlineIndicatorSize() {
    final avatarSize = _getSize();
    return avatarSize * 0.25;
  }

  Widget _buildContent(BuildContext context) {
    
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return ClipOval(
        child: Image.network(
          imageUrl!,
          width: _getSize(),
          height: _getSize(),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildFallback(context),
        ),
      );
    }
    
    return _buildFallback(context);
  }

  Widget _buildFallback(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      width: _getSize(),
      height: _getSize(),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor ?? theme.primaryColor.withValues(alpha: 0.1),
      ),
      child: Center(
        child: initials != null && initials!.isNotEmpty
            ? Text(
                initials!.toUpperCase(),
                style: TextStyle(
                  fontSize: _getFontSize(),
                  fontWeight: FontWeight.w600,
                  color: textColor ?? theme.primaryColor,
                ),
              )
            : Icon(
                placeholderIcon ?? Icons.person,
                size: _getSize() * 0.6,
                color: textColor ?? theme.primaryColor.withValues(alpha: 0.7),
              ),
      ),
    );
  }

  Widget _buildOnlineIndicator() {
    return Positioned(
      bottom: 0,
      right: 0,
      child: Container(
        width: _getOnlineIndicatorSize(),
        height: _getOnlineIndicatorSize(),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isOnline ? Colors.green : Colors.grey,
          border: Border.all(
            color: Colors.white,
            width: 2.0,
          ),
        ),
      ),
    );
  }

  Widget _buildBadge() {
    return Positioned(
      top: -2,
      right: -2,
      child: badge!,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    Widget avatar = _buildContent(context);
    
    if (showBorder) {
      avatar = Container(
        width: _getSize() + (borderWidth * 2),
        height: _getSize() + (borderWidth * 2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor ?? theme.primaryColor,
            width: borderWidth,
          ),
        ),
        child: Center(child: avatar),
      );
    }

    Widget result = Stack(
      clipBehavior: Clip.none,
      children: [
        avatar,
        if (showOnlineIndicator) _buildOnlineIndicator(),
        if (badge != null) _buildBadge(),
      ],
    );

    if (onTap != null) {
      result = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(_getSize()),
          child: result,
        ),
      );
    }

    return result;
  }
}

// Notification Badge Widget
class NotificationBadge extends StatelessWidget {
  final int count;
  final Color? backgroundColor;
  final Color? textColor;
  final double? size;

  const NotificationBadge({
    super.key,
    required this.count,
    this.backgroundColor,
    this.textColor,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final badgeSize = size ?? 20.0;
    
    return Container(
      width: badgeSize,
      height: badgeSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor ?? Colors.red,
      ),
      child: Center(
        child: Text(
          count > 99 ? '99+' : count.toString(),
          style: TextStyle(
            color: textColor ?? Colors.white,
            fontSize: badgeSize * 0.6,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// Usage Examples:
// ProfileAvatar(
//   imageUrl: 'https://example.com/avatar.jpg',
//   size: AvatarSize.large,
//   showBorder: true,
//   onTap: () => print('Avatar tapped'),
// )
//
// ProfileAvatar(
//   initials: 'JD',
//   size: AvatarSize.medium,
//   showOnlineIndicator: true,
//   isOnline: true,
//   backgroundColor: Colors.blue.shade100,
// )
//
// ProfileAvatar(
//   initials: 'AB',
//   badge: NotificationBadge(count: 3),
//   onTap: () => print('Profile with badge tapped'),
// )