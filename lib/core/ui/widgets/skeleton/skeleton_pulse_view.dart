import 'package:material_ui/material_ui.dart';

class SkeletonPulseView extends StatefulWidget {
  const SkeletonPulseView({super.key, required this.child});

  final Widget child;

  @override
  State<SkeletonPulseView> createState() => _SkeletonPulseViewState();
}

class _SkeletonPulseViewState extends State<SkeletonPulseView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _animation = Tween(begin: 0.4, end: 1.0).animate(_controller);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
      _controller.value = 1;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FadeTransition(opacity: _animation, child: widget.child);
}
