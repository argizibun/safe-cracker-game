import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  double _currentAngle = 0.0;
  double _startAngle = 0.0;
  late AnimationController _pulseController;
  late AnimationController _numberPopController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _numberPopController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _numberPopController.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    final center = (context.findRenderObject() as RenderBox).size.center(Offset.zero);
    final touchPosition = details.localPosition;
    final newAngle = atan2(touchPosition.dy - center.dy, touchPosition.dx - center.dx);
    setState(() {
      _currentAngle = newAngle - _startAngle;
    });
    _numberPopController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFCDB4DB), Color(0xFFBDE0FE)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildHeader(),
                const Spacer(),
                _buildDial(),
                const Spacer(),
                _buildValueDisplay(),
                const Spacer(),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFFF3366), Color(0xFFFF8B99)]),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    offset: const Offset(0, 4),
                    blurRadius: 0,
                  )
                ],
                 border: Border.all(color: Colors.white.withOpacity(0.5), width: 2)
              ),
              child: Text(
                'Level 05',
                style: GoogleFonts.fredoka(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Sweet Safe',
              style: GoogleFonts.fredoka(
                color: const Color(0xFF4A00E0),
                fontWeight: FontWeight.w900,
                fontSize: 30,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: const Color(0xFFF8BBD0), width: 4),
          ),
          child: Row(
            children: [
              const Icon(Icons.timer, color: Color(0xFFFF3366)),
              const SizedBox(width: 8),
              Text(
                '00:45',
                style: GoogleFonts.fredoka(
                  color: Colors.grey[800],
                  fontWeight: FontWeight.w900,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDial() {
    return GestureDetector(
      onPanStart: (details) {
        final center = (context.findRenderObject() as RenderBox).size.center(Offset.zero);
        final touchPosition = details.localPosition;
        _startAngle = atan2(touchPosition.dy - center.dy, touchPosition.dx - center.dx) - _currentAngle;
      },
      onPanUpdate: _onPanUpdate,
      child: Transform.rotate(
        angle: _currentAngle,
        child: SizedBox(
          width: 300,
          height: 300,
          child: AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  // Outer shadow
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00E5FF).withOpacity(0.6 * _pulseController.value),
                          blurRadius: 50,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                  ),
                  // Main dial body
                  Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Colors.white, Color(0xFFE0E0E0)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(color: Colors.white, width: 6),
                    ),
                  ),
                  // Inner decorative circle
                  Container(
                    width: 250,
                    height: 250,
                     decoration: BoxDecoration(
                      shape: BoxShape.circle,
                       gradient: const LinearGradient(
                        colors: [Color(0xFFE1F5FE), Color(0xFFEDE7F6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(color: Colors.white, width: 8),
                    ),
                  ),
                   // Inner gradient circle
                  Container(
                    width: 200,
                    height: 200,
                     decoration: BoxDecoration(
                      shape: BoxShape.circle,
                       gradient: const LinearGradient(
                        colors: [Color(0xFF7C4DFF), Color(0xFF448AFF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  // Center knob
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFD600), Color(0xFFFFAB00)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                       border: Border.all(color: Colors.white, width: 4),
                         boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: const Offset(0, 5),
                            blurRadius: 0,
                          )
                        ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildValueDisplay() {
    return ScaleTransition(
      scale: Tween<double>(begin: 1.0, end: 1.1).animate(
        CurvedAnimation(
          parent: _numberPopController,
          curve: Curves.elasticOut,
        ),
      ),
      child: Container(
         padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
         decoration: BoxDecoration(
           color: Colors.white,
           borderRadius: BorderRadius.circular(24),
           border: Border.all(color: const Color(0xFFFFD180), width: 4),
           boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                offset: const Offset(0, 8),
                blurRadius: 0,
              )
            ],
         ),
        child: Column(
          children: [
            Text(
              'Value',
              style: GoogleFonts.fredoka(
                color: Colors.grey[400],
                fontWeight: FontWeight.bold,
                fontSize: 12,
                letterSpacing: 2,
              ),
            ),
            Text(
              '42',
              style: GoogleFonts.fredoka(
                color: Colors.grey[900],
                fontWeight: FontWeight.w900,
                fontSize: 60,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        // Progress bar
        Container(
          height: 28,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white, width: 3),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: const LinearProgressIndicator(
              value: 0.33,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00C853)),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // Buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.grey[600],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                   side: const BorderSide(color: Color(0xFFE0E0E0), width: 4)
                ),
                onPressed: () {},
                icon: const Icon(Icons.vibration),
                label: const Text('Haptic', style: TextStyle(fontWeight: FontWeight.w900)),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                   backgroundColor: const Color(0xFFFFD600),
                   foregroundColor: Colors.yellow[900],
                   padding: const EdgeInsets.symmetric(vertical: 16),
                   shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                   side: const BorderSide(color: Color(0xFFFFB300), width: 4)
                ),
                onPressed: () {},
                icon: const Icon(Icons.lock_open),
                label: const Text('Unlock', style: TextStyle(fontWeight: FontWeight.w900)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
