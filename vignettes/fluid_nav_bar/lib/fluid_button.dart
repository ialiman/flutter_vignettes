import 'package:flutter/material.dart';

import './fluid_icon.dart';
import './curves.dart';

typedef void FluidNavBarButtonPressedCallback();

class FluidNavBarButton extends StatefulWidget {
  static const nominalExtent = const Size(64, 64);

  final FluidFillIconData _iconData;
  final bool _selected;
  final FluidNavBarButtonPressedCallback _onPressed;

  FluidNavBarButton(FluidFillIconData iconData, bool selected, FluidNavBarButtonPressedCallback onPressed)
      : _iconData = iconData,
        _selected = selected,
        _onPressed = onPressed;

  @override
  State createState() {
    return _FluidNavBarButtonState(_iconData, _selected, _onPressed);
  }
}

class _FluidNavBarButtonState extends State<FluidNavBarButton> with SingleTickerProviderStateMixin {
  static const double _activeOffset = 16;
  static const double _defaultOffset = 0;
  static const double _radius = 25;

  // Scale factor for the "pop up" z-layer effect
  static const double _scaleSelected = 1.25;
  static const double _scaleDefault = 1.0;

  FluidFillIconData _iconData;
  bool _selected;
  FluidNavBarButtonPressedCallback _onPressed;

  late AnimationController _animationController;
  late Animation<double> _animation;

  _FluidNavBarButtonState(FluidFillIconData iconData, bool selected, FluidNavBarButtonPressedCallback onPressed)
      : _iconData = iconData,
        _selected = selected,
        _onPressed = onPressed;

  @override
  void initState() {
    // Faster animation: 800ms forward, 400ms reverse (was 1666/833)
    _animationController = AnimationController(
        duration: const Duration(milliseconds: 800), reverseDuration: const Duration(milliseconds: 400), vsync: this);
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_animationController)
      ..addListener(() {
        setState(() {});
      });
    _startAnimation();

    super.initState();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(context) {
    const ne = FluidNavBarButton.nominalExtent;
    // Bouncier curves: 0.25 period (was 0.38/0.6)
    final offsetCurve = _selected ? ElasticOutCurve(0.25) : Curves.easeInQuint;
    final scaleCurve = _selected ? CenteredElasticOutCurve(0.4) : CenteredElasticInCurve(0.4);
    // Scale curve for the z-layer pop effect
    final popCurve = _selected ? ElasticOutCurve(0.3) : Curves.easeOutQuint;

    final progress = LinearPointCurve(0.28, 0.0).transform(_animation.value);

    final offset = Tween<double>(begin: _defaultOffset, end: _activeOffset).transform(offsetCurve.transform(progress));
    final scaleCurveScale = 0.50;
    final scaleY = 0.5 + scaleCurve.transform(progress) * scaleCurveScale + (0.5 - scaleCurveScale / 2);

    // Z-layer scale: button pops up in size when selected
    final popScale = Tween<double>(begin: _scaleDefault, end: _scaleSelected).transform(popCurve.transform(progress));

    // Create a parameterizable flat button with a fluid fill icon
    return GestureDetector(
      // We wan't to know when this button was tapped, don't bother letting out children know as well
      onTap: _onPressed,
      behavior: HitTestBehavior.opaque,
      child: Container(
        // Alignment container to the circle
        constraints: BoxConstraints.tight(ne),
        alignment: Alignment.center,
        child: Transform.scale(
          scale: popScale,
          child: Container(
            // This container just draws a circle with a certain radius and offset
            margin: EdgeInsets.all(ne.width / 2 - _radius),
            constraints: BoxConstraints.tight(Size.square(_radius * 2)),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: CircleBorder(),
            ),
            transform: Matrix4.translationValues(0, -offset, 0),
            // Create a fluid fill icon that get's filled in with a slight delay to the buttons animation
            child: FluidFillIcon(
              _iconData,
              LinearPointCurve(0.25, 1.0).transform(_animation.value),
              scaleY,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(oldWidget) {
    setState(() {
      _selected = widget._selected;
    });
    _startAnimation();
    super.didUpdateWidget(oldWidget);
  }

  void _startAnimation() {
    if (_selected) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }
}
