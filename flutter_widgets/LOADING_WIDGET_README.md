# ElegantLoading Widget - 5 Beautiful Loading Animations 🔄

A customizable Flutter loading widget with 5 different animation styles. Perfect for indicating loading states in your app.

## BBCode Forum Post

```bbcode
[b][size=16]🔄 ElegantLoading - Beautiful Flutter Loading Widget[/size][/b]

[b]Overview:[/b]
A fully customizable loading widget with 5 different animation styles - circular, linear, dots, pulse, and wave animations.

[b]✨ Features:[/b]
[list]
[*]5 different loading animation styles
[*]Customizable colors, sizes, and durations
[*]Optional loading messages
[*]Full-screen overlay support
[*]Smooth animations with performance optimization
[*]Easy integration - just copy & paste
[/list]

[b]📋 Available Styles:[/b]
[list]
[*][color=#007acc]LoadingStyle.circular[/color] - Classic spinning circle
[*][color=#007acc]LoadingStyle.linear[/color] - Progress bar style
[*][color=#007acc]LoadingStyle.dots[/color] - Bouncing dots animation
[*][color=#007acc]LoadingStyle.pulse[/color] - Pulsing circle effect
[*][color=#007acc]LoadingStyle.wave[/color] - Wave bars animation
[/list]

[b]🚀 Basic Usage:[/b]
[code]
ElegantLoading(
  style: LoadingStyle.wave,
  message: 'Loading...',
  color: Colors.blue,
)
[/code]

[b]🎨 Customization Options:[/b]
[code]
ElegantLoading(
  style: LoadingStyle.dots,
  size: 60.0,
  color: Colors.purple,
  message: 'Please wait...',
  animationDuration: Duration(milliseconds: 800),
  messageStyle: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  ),
)
[/code]

[b]📱 Full Screen Overlay:[/b]
[code]
LoadingOverlay(
  isLoading: isLoadingState,
  child: YourMainContent(),
  loadingWidget: ElegantLoading(
    style: LoadingStyle.pulse,
    message: 'Processing...',
    showBackground: true,
  ),
)
[/code]

[b]💾 Installation:[/b]
1. Copy the [color=#ff6b35]elegant_loading.dart[/color] file to your project
2. Import: [color=#666]import 'path/to/elegant_loading.dart';[/color]
3. Use anywhere in your app!

[b]🎯 Perfect for:[/b]
[list]
[*]API calls and data fetching
[*]Form submissions
[*]File uploads/downloads
[*]Authentication flows
[*]Any async operations
[/list]

[b]⚡ Performance:[/b]
Optimized animations using Flutter's animation framework. Smooth 60fps performance on all devices.

[url=https://github.com/your-repo][img]https://img.shields.io/badge/Download-Code-brightgreen[/img][/url]

[i]Ready to use - no external dependencies required![/i]
```

## Widget Code

Copy this entire file and save it as `elegant_loading.dart`:

```dart
import 'package:flutter/material.dart';
import 'dart:math' as math;

enum LoadingStyle { circular, linear, dots, pulse, wave }

class ElegantLoading extends StatefulWidget {
  final LoadingStyle style;
  final Color? color;
  final double size;
  final double strokeWidth;
  final String? message;
  final TextStyle? messageStyle;
  final Duration animationDuration;
  final bool showBackground;
  final Color? backgroundColor;

  const ElegantLoading({
    super.key,
    this.style = LoadingStyle.circular,
    this.color,
    this.size = 40.0,
    this.strokeWidth = 4.0,
    this.message,
    this.messageStyle,
    this.animationDuration = const Duration(milliseconds: 1200),
    this.showBackground = false,
    this.backgroundColor,
  });

  @override
  State<ElegantLoading> createState() => _ElegantLoadingState();
}

class _ElegantLoadingState extends State<ElegantLoading>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.linear),
    );
    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Widget _buildCircularLoading() {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: CircularProgressIndicator(
        strokeWidth: widget.strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(
          widget.color ?? Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildLinearLoading() {
    return Container(
      width: widget.size * 2,
      height: widget.strokeWidth,
      child: LinearProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(
          widget.color ?? Theme.of(context).primaryColor,
        ),
        backgroundColor: (widget.color ?? Theme.of(context).primaryColor)
            .withValues(alpha: 0.2),
      ),
    );
  }

  Widget _buildDotsLoading() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final delay = index * 0.2;
            final animationValue = (_animation.value + delay) % 1.0;
            final scale = math.sin(animationValue * math.pi) * 0.5 + 0.5;
            
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              child: Transform.scale(
                scale: 0.5 + scale * 0.5,
                child: Container(
                  width: widget.size / 4,
                  height: widget.size / 4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (widget.color ?? Theme.of(context).primaryColor)
                        .withValues(alpha: 0.3 + scale * 0.7),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildPulseLoading() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final scale = (math.sin(_animation.value * math.pi * 2) * 0.2) + 0.8;
        final opacity = (math.sin(_animation.value * math.pi * 2) * 0.3) + 0.7;
        
        return Transform.scale(
          scale: scale,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: (widget.color ?? Theme.of(context).primaryColor)
                  .withValues(alpha: opacity),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWaveLoading() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) {
            final delay = index * 0.1;
            final animationValue = (_animation.value + delay) % 1.0;
            final height = math.sin(animationValue * math.pi) * (widget.size / 2) + 
                          (widget.size / 4);
            
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 1),
              width: widget.size / 8,
              height: height,
              decoration: BoxDecoration(
                color: widget.color ?? Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(widget.size / 16),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildLoadingWidget() {
    switch (widget.style) {
      case LoadingStyle.circular:
        return _buildCircularLoading();
      case LoadingStyle.linear:
        return _buildLinearLoading();
      case LoadingStyle.dots:
        return _buildDotsLoading();
      case LoadingStyle.pulse:
        return _buildPulseLoading();
      case LoadingStyle.wave:
        return _buildWaveLoading();
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget loading = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildLoadingWidget(),
        if (widget.message != null) ...[
          const SizedBox(height: 16),
          Text(
            widget.message!,
            style: widget.messageStyle ??
                Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: widget.color ?? Theme.of(context).primaryColor,
                ),
          ),
        ],
      ],
    );

    if (widget.showBackground) {
      return Container(
        color: widget.backgroundColor ?? Colors.black.withValues(alpha: 0.5),
        child: Center(child: loading),
      );
    }

    return loading;
  }
}

// Full Screen Loading Overlay
class LoadingOverlay extends StatelessWidget {
  final Widget child;
  final bool isLoading;
  final ElegantLoading loadingWidget;

  const LoadingOverlay({
    super.key,
    required this.child,
    required this.isLoading,
    this.loadingWidget = const ElegantLoading(
      message: 'Loading...',
      showBackground: true,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned.fill(
            child: loadingWidget,
          ),
      ],
    );
  }
}
```

## Usage Examples

### 1. Simple Loading
```dart
ElegantLoading()
```

### 2. Wave Animation with Message
```dart
ElegantLoading(
  style: LoadingStyle.wave,
  message: 'Loading data...',
  color: Colors.blue,
)
```

### 3. Custom Dots Animation
```dart
ElegantLoading(
  style: LoadingStyle.dots,
  size: 60,
  animationDuration: Duration(milliseconds: 800),
  color: Colors.purple,
)
```

### 4. Full Screen Overlay
```dart
LoadingOverlay(
  isLoading: _isLoading,
  child: YourMainWidget(),
  loadingWidget: ElegantLoading(
    style: LoadingStyle.pulse,
    message: 'Processing...',
    showBackground: true,
  ),
)
```

### 5. Linear Progress with Custom Style
```dart
ElegantLoading(
  style: LoadingStyle.linear,
  message: 'Uploading file...',
  messageStyle: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: Colors.grey[700],
  ),
)
```

---

**🎯 Perfect for your Flutter community forum!** Users can copy the BBCode post and the widget code directly.