import 'package:flutter/material.dart';

class MolecularBackground extends StatelessWidget {
  const MolecularBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: MolecularPatternPainter(), child: Container());
  }
}

class MolecularPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    final colors = [
      Colors.red.withOpacity(0.4),
      Colors.yellow.withOpacity(0.4),
      Colors.green.withOpacity(0.4),
      Colors.blue.withOpacity(0.4),
    ];

    final nodeRadius = 5.0;
    final spacing = 100.0;

    // Draw nodes and connections
    for (double y = 0; y < size.height + spacing; y += spacing) {
      for (double x = 0; x < size.width + spacing; x += spacing) {
        final offset = Offset(x, y);
        final colorIndex = ((x + y) / spacing).floor() % colors.length;

        // Draw connections to nearby nodes
        if (x < size.width - spacing) {
          paint.color = Colors.white.withOpacity(0.1);
          paint.strokeWidth = 1;
          canvas.drawLine(offset, Offset(x + spacing, y), paint);
        }
        if (y < size.height - spacing) {
          paint.color = Colors.white.withOpacity(0.1);
          paint.strokeWidth = 1;
          canvas.drawLine(offset, Offset(x, y + spacing), paint);
        }
        if (x < size.width - spacing && y < size.height - spacing) {
          paint.color = Colors.white.withOpacity(0.08);
          paint.strokeWidth = 1;
          canvas.drawLine(offset, Offset(x + spacing, y + spacing), paint);
        }

        // Draw nodes
        paint.color = colors[colorIndex];
        paint.style = PaintingStyle.fill;
        canvas.drawCircle(offset, nodeRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
