import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:aletha_exercise_app/models/exercise_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'timer_screen.dart';

class DetailScreen extends StatelessWidget {
  final Exercise exercise;
  const DetailScreen({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black, Color(0xFF1E1E1E)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          CustomScrollView(
            slivers: [
              // Responsive AppBar
              SliverAppBar(
                backgroundColor: Colors.transparent,
                expandedHeight: height * 0.40,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Hero(
                        tag: exercise.id,
                        child: Image.asset(
                          "assets/images/background.jpg",
                          fit: BoxFit.cover,
                        ),
                      ),

                      // Logo in top-center
                      Positioned(
                        top: height * 0.05,
                        left: width * 0.1,
                        child: SvgPicture.asset(
                          "assets/images/alethaLogoWhite.svg",
                          height: width * 0.30,
                          width: width * 0.30,
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),

                      // Bottom gradient overlay
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.black87, Colors.transparent],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),

                      // Title
                      Positioned(
                        bottom: height * 0.05,
                        left: width * 0.05,
                        child: Text(
                          exercise.name,
                          style: TextStyle(
                            fontSize: width * 0.07,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: const [
                              Shadow(
                                blurRadius: 10,
                                color: Colors.black,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Details Section
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05,
                    vertical: height * 0.03,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Description card
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                          child: Container(
                            padding: EdgeInsets.all(width * 0.04),
                            color: Colors.white.withOpacity(0.05),
                            child: Text(
                              exercise.description,
                              style: TextStyle(
                                fontSize: width * 0.04,
                                height: 1.5,
                                color: Colors.white70,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.025),

                      // Info badges row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _infoBadge(Icons.timer, "${exercise.duration} sec",
                              Colors.blueAccent, width),
                          _infoBadge(Icons.star, exercise.difficulty,
                              Colors.purpleAccent, width),
                        ],
                      ),
                      SizedBox(height: height * 0.09),

                      // Start Button (responsive circle)
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => TimerScreen(exercise: exercise),
                              ),
                            );
                          },
                          child: Container(
                            height: width * 0.22,
                            width: width * 0.22,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [Colors.blueAccent, Colors.purpleAccent],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blueAccent.withOpacity(0.6),
                                  blurRadius: 20,
                                  spreadRadius: 4,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.play_arrow,
                              size: width * 0.12,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.02),

                      const Center(
                        child: Text(
                          "Tap to Start Exercise",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white60,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Floating Back button
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 12,
            child: CircleAvatar(
              backgroundColor: Colors.white12,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoBadge(IconData icon, String text, Color color, double width) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: width * 0.025,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.6), width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: width * 0.05),
          SizedBox(width: width * 0.02),
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: width * 0.04,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
