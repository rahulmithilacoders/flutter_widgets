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

// Usage Examples:
// ElegantLoading(
//   style: LoadingStyle.circular,
//   message: 'Loading...',
//   color: Colors.blue,
// )
//
// ElegantLoading(
//   style: LoadingStyle.dots,
//   size: 60,
//   animationDuration: Duration(milliseconds: 800),
// )
//
// LoadingOverlay(
//   isLoading: true,
//   child: YourContent(),
//   loadingWidget: ElegantLoading(
//     style: LoadingStyle.wave,
//     message: 'Please wait...',
//     showBackground: true,
//   ),
// )