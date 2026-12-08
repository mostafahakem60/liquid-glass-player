import 'package:flutter/material.dart';

class GlassSlider extends StatefulWidget {
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;
  final ValueChanged<double>? onChangeEnd;
  final Color activeColor;
  final Color inactiveColor;

  const GlassSlider({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.onChangeEnd,
    this.activeColor = const Color(0xFF007AFF),
    this.inactiveColor = const Color(0x33FFFFFF),
  });

  @override
  State<GlassSlider> createState() => _GlassSliderState();
}

class _GlassSliderState extends State<GlassSlider> {
  double _dragValue = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragStart: (details) {
        setState(() {
          _dragValue = widget.value;
        });
      },
      onHorizontalDragUpdate: (details) {
        final box = context.findRenderObject() as RenderBox;
        final localPosition = box.globalToLocal(details.globalPosition);
        final width = box.size.width;
        final percentage = (localPosition.dx / width).clamp(0.0, 1.0);
        final newValue = widget.min + percentage * (widget.max - widget.min);
        setState(() {
          _dragValue = newValue;
        });
        widget.onChanged(newValue);
      },
      onHorizontalDragEnd: (details) {
        if (widget.onChangeEnd != null) {
          widget.onChangeEnd!(_dragValue);
        }
      },
      child: Container(
        height: 4,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          color: widget.inactiveColor.withOpacity(0.5),
        ),
        child: Stack(
          children: [
            Container(
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                gradient: LinearGradient(
                  colors: [
                    widget.activeColor,
                    widget.activeColor.withOpacity(0.6),
                  ],
                ),
              ),
              width: MediaQuery.of(context).size.width *
                  ((_dragValue - widget.min) / (widget.max - widget.min)).clamp(0.0, 1.0),
            ),
            Positioned(
              right: 0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOut,
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: widget.activeColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: widget.activeColor.withOpacity(0.5),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.circle,
                    size: 4,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
