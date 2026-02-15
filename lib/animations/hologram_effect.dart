import 'package:flutter/material.dart';

class HologramEffect extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const HologramEffect({
    super.key,
    required this.child,
    this.duration = const Duration(seconds: 3),
  });

  @override
  State<HologramEffect> createState() => _HologramEffectState();
}

class _HologramEffectState extends State<HologramEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _hueAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..repeat(reverse: true);

    _opacityAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.3, end: 0.8), weight: 1),
      TweenSequenceItem(tween: Tween<double>(begin: 0.8, end: 0.3), weight: 1),
    ]).animate(_controller);

    _hueAnimation = Tween<double>(begin: 0, end: 2 * 3.14159).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              colors: [
                Colors.blue.withOpacity(_opacityAnimation.value),
                Colors.purple.withOpacity(_opacityAnimation.value * 0.7),
                Colors.cyan.withOpacity(_opacityAnimation.value),
              ],
              stops: const [0.0, 0.5, 1.0],
              transform: _GradientTransform(_hueAnimation.value),
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: widget.child,
        );
      },
      child: widget.child,
    );
  }
}

class _GradientTransform extends GradientTransform {
  final double hueRotation;

  const _GradientTransform(this.hueRotation);

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.rotationZ(hueRotation);
  }
}
