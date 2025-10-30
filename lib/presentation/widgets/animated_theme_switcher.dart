import 'package:flutter/material.dart';

class AnimatedThemeSwitcher extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onToggle;

  const AnimatedThemeSwitcher({
    super.key,
    required this.isDark,
    required this.onToggle,
  });

  @override
  State<AnimatedThemeSwitcher> createState() => _AnimatedThemeSwitcherState();
}

class _AnimatedThemeSwitcherState extends State<AnimatedThemeSwitcher>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
      value: widget.isDark ? 1 : 0,
    );
  }

  @override
  void didUpdateWidget(covariant AnimatedThemeSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isDark) {
      _ctrl.forward();
    } else {
      _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = Color.lerp(
      Colors.grey.shade200,
      const Color(0xFF171717),
      _ctrl.value,
    );

    return GestureDetector(
      onTap: () => widget.onToggle(!widget.isDark),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1 + 0.2 * _ctrl.value),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Botón deslizante
                Stack(
                  children: [
                    Container(
                      width: 64,
                      height: 32,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: LinearGradient(
                          colors: widget.isDark
                              ? [const Color(0xFF4D4D4D), const Color(0xFF101010)]
                              : [const Color(0xFF7DD3FC), const Color(0xFF0EA5E9)],
                        ),
                      ),
                    ),
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOut,
                      left: widget.isDark ? 32 : 0,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: widget.isDark
                                  ? Colors.black.withOpacity(0.4)
                                  : Colors.blue.withOpacity(0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: RotationTransition(
                          turns: Tween(begin: 0.0, end: 0.5).animate(_ctrl),
                          child: Icon(
                            widget.isDark ? Icons.dark_mode : Icons.wb_sunny,
                            size: 18,
                            color: widget.isDark
                                ? Colors.amber.shade100
                                : Colors.orange.shade400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                // Texto que cambia
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position:
                          Tween<Offset>(begin: const Offset(0.2, 0), end: Offset.zero)
                              .animate(anim),
                      child: child,
                    ),
                  ),
                  child: Text(
                    widget.isDark ? "Dark" : "Light",
                    key: ValueKey(widget.isDark),
                    style: TextStyle(
                      color: widget.isDark ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
