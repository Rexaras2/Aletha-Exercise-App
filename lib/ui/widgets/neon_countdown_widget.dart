import 'package:flutter/material.dart';

class NeonCountdown extends StatefulWidget {
  final int remaining;
  final int total;

  const NeonCountdown({super.key, required this.remaining, required this.total});

  @override
  State<NeonCountdown> createState() => _NeonCountdownState();
}

class _NeonCountdownState extends State<NeonCountdown>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progress = 1 - (widget.remaining / widget.total);

    return AnimatedBuilder(
      animation: _glowController,
      builder: (context, child) {
        return SizedBox(
          height: 300,
          width: 300,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer pulsing halo
              Container(
                height: 280 + (_glowController.value * 20),
                width: 280 + (_glowController.value * 20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.purpleAccent.withOpacity(0.05),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(
                          0.4 + (_glowController.value * 0.4)),
                      blurRadius: 40,
                      spreadRadius: 20,
                    )
                  ],
                ),
              ),

              // Neon circular progress
              ShaderMask(
                shaderCallback: (rect) {
                  return SweepGradient(
                    startAngle: 0,
                    endAngle: 3.14 * 2,
                    colors: [
                      Colors.purpleAccent,
                      Colors.blueAccent,
                      Colors.cyanAccent,
                      Colors.purpleAccent,
                    ],
                    stops: const [0.0, 0.4, 0.7, 1.0],
                    transform: GradientRotation(
                        _glowController.value * 6.28), // rotating sweep
                  ).createShader(rect);
                },
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 14,
                  valueColor:
                  const AlwaysStoppedAnimation<Color>(Colors.white),
                  backgroundColor: Colors.white12,
                ),
              ),

              // Countdown number with bounce
              TweenAnimationBuilder(
                tween: Tween<double>(begin: 1, end: 1.2),
                duration: const Duration(milliseconds: 300),
                builder: (context, scale, child) {
                  return Transform.scale(
                    scale: widget.remaining <= 5 ? scale : 1.0,
                    child: Text(
                      "${widget.remaining}",
                      style: TextStyle(
                        fontSize: widget.remaining <= 5 ? 72 : 54,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 30,
                            color: widget.remaining <= 5
                                ? Colors.redAccent
                                : Colors.blueAccent,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
