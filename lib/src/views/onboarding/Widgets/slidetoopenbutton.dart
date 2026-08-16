import 'package:flutter/material.dart';

class Slidetoopenbutton extends StatefulWidget {
  final VoidCallback onCompleted;

  const Slidetoopenbutton({
    super.key,
    required this.onCompleted,
  });

  @override
  State<Slidetoopenbutton> createState() => _SlidetoopenbuttonState();
}

class _SlidetoopenbuttonState extends State<Slidetoopenbutton> {
  double _progress = 0.0;
  bool _loading = false;

  String get _label {
    if (_loading) {
      return 'Loading...';
    }

    if (_progress >= 0.60) {
      return 'Almost there';
    }

    if (_progress >= 0.30) {
      return 'Keep going';
    }

    return "Let's Go";
  }

  void _onDragUpdate(DragUpdateDetails details) {
    if (_loading) return;

    final box = context.findRenderObject() as RenderBox;
    final width = box.size.width;

    setState(() {
      _progress += details.delta.dx / width;

      _progress = _progress.clamp(0.0, 1.0);
    });
  }

  Future<void> _onDragEnd() async {
    if (_loading) return;

    // 75% reached
    if (_progress >= 0.75) {
      setState(() {
        _progress = 1.0;
        _loading = true;
      });

      await Future.delayed(
        const Duration(milliseconds: 700),
      );

      if (!mounted) return;

      widget.onCompleted();
    } else {
      // Not enough → return to beginning
      setState(() {
        _progress = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: 55,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFD9FF3F),
        borderRadius: BorderRadius.circular(30),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const thumbSize = 50.0;
          const horizontalPadding = 3.0;

          final maxPosition =
              constraints.maxWidth -
                  thumbSize -
                  (horizontalPadding * 2);

          return Stack(
            alignment: Alignment.center,
            children: [

              Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 150),
                  child: Text(
                    _label,
                    key: ValueKey(_label),
                    style: textTheme.labelLarge!.copyWith(
                      color: Colors.blueGrey,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              Positioned(
                left: horizontalPadding +
                    (maxPosition * _progress),
                child: GestureDetector(
                  onHorizontalDragUpdate: _onDragUpdate,
                  onHorizontalDragEnd: (_) => _onDragEnd(),
                  child: Container(
                    width: thumbSize,
                    height: thumbSize,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: _loading
                          ? const SizedBox(
                        width: 15,
                        height: 15,
                        child: CircularProgressIndicator(
                          strokeWidth: 1.5,
                          color: Colors.blueGrey,
                        ),
                      )
                          : Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}