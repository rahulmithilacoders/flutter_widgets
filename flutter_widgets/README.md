# Flutter Elegant Widgets 🎨

A collection of beautiful, customizable, and ready-to-use Flutter UI widgets with minimalist design principles.

## Widgets Included

### 1. ElegantCard
A versatile card widget with hover effects and full customization.

```dart
ElegantCard(
  elevation: 4.0,
  borderRadius: BorderRadius.circular(16.0),
  onTap: () => print('Card tapped'),
  child: Column(
    children: [
      Text('Title', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      Text('Description text'),
    ],
  ),
)
```

### 2. ElegantButton
Multiple button styles with loading states and icon support.

```dart
ElegantButton(
  text: 'Primary Button',
  style: ElegantButtonStyle.primary,
  icon: Icons.star,
  onPressed: () => print('Button pressed'),
)
```

Available styles: `primary`, `secondary`, `outline`, `ghost`, `danger`

### 3. ElegantInput
Input field with validation, multiple styles, and customization options.

```dart
ElegantInput(
  label: 'Email',
  hint: 'Enter your email',
  prefixIcon: Icons.email,
  validator: (value) {
    if (value?.isEmpty ?? true) return 'Email is required';
    return null;
  },
)
```

Available styles: `outlined`, `filled`, `underlined`

### 4. ProfileAvatar
Profile picture widget with initials fallback, online indicators, and badges.

```dart
ProfileAvatar(
  initials: 'JD',
  size: AvatarSize.large,
  showOnlineIndicator: true,
  isOnline: true,
  badge: NotificationBadge(count: 5),
)
```

### 5. ElegantLoading
Various loading animations with customizable styles.

```dart
ElegantLoading(
  style: LoadingStyle.wave,
  message: 'Loading...',
  color: Colors.blue,
)
```

Available styles: `circular`, `linear`, `dots`, `pulse`, `wave`

## Quick Start

1. Copy the widget files from `lib/widgets/` to your project
2. Import the widgets you need:

```dart
import 'path/to/widgets/elegant_card.dart';
import 'path/to/widgets/elegant_button.dart';
// ... other imports
```

3. Use them in your Flutter app!

## Running the Example

```bash
cd flutter_widgets
flutter pub get
flutter run example/main.dart
```

## Features

- ✨ Elegant, minimalist design
- 🎨 Fully customizable colors, sizes, and styles
- 📱 Responsive and adaptive
- 🎯 Easy to integrate (copy & paste ready)
- 🔄 Smooth animations and interactions
- 🎪 Comprehensive examples included

## Customization

All widgets support extensive customization through constructor parameters:
- Colors (background, text, border, etc.)
- Sizes and dimensions
- Border radius and styling
- Animation durations
- Callbacks and interactions

Perfect for Flutter community sharing and rapid prototyping!