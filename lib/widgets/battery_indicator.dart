import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class BatteryPainter extends CustomPainter {
  final int batteryLevel;

  BatteryPainter({required this.batteryLevel});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint();
    final double w = size.width, h = size.height;
    final double bodyW = w * 0.75, bodyH = h * 0.65;
    final double tipW = w * 0.2, tipH = h * 0.15;
    final double left = (w - bodyW) / 2;
    final double top = (h - bodyH - tipH) / 2 + tipH;

    // Tip
    canvas.drawRect(
      Rect.fromLTWH((w - tipW)/2, top - tipH, tipW, tipH),
      paint..color = Colors.white..style = PaintingStyle.fill,
    );

    // Body outline
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(left, top, bodyW, bodyH),
        const Radius.circular(6),
      ),
      paint..color = Colors.white..style = PaintingStyle.stroke..strokeWidth = 2,
    );

    // Battery segments (horizontal bars) - 4 horizontal segments filling from bottom
    const int totalSegments = 4;
    final int filledSegments = ((batteryLevel / 100) * totalSegments).round().clamp(0, totalSegments);

    final Color fillColor = batteryLevel >= 60
        ? const Color(0xFF4CAF50)
        : batteryLevel >= 30
            ? const Color(0xFFFFEB3B)
            : const Color(0xFFF44336);

    // Draw horizontal segments with spacing (filling from bottom up)
    const double segmentSpacing = 1.0; // Gap between segments
    final double availableHeight = bodyH - 4; // Account for padding
    final double segmentHeight = (availableHeight - (segmentSpacing * (totalSegments - 1))) / totalSegments;

    for (int i = 0; i < totalSegments; i++) {
      // Fill from bottom to top (reverse the order)
      final int reverseIndex = totalSegments - 1 - i;
      final double segmentY = top + 2 + (reverseIndex * (segmentHeight + segmentSpacing));

      if (i < filledSegments) {
        // Filled segment - solid colored bar
        canvas.drawRect(
          Rect.fromLTWH(left + 2, segmentY, bodyW - 4, segmentHeight),
          paint..color = fillColor..style = PaintingStyle.fill,
        );
      } else {
        // Empty segment - subtle background
        canvas.drawRect(
          Rect.fromLTWH(left + 2, segmentY, bodyW - 4, segmentHeight),
          paint..color = Colors.white.withOpacity(0.1)..style = PaintingStyle.fill,
        );
      }
    }
  }

  @override
  bool shouldRepaint(BatteryPainter old) => old.batteryLevel != batteryLevel;
}

class BatteryIndicator extends StatelessWidget {
  final int batteryLevel;

  const BatteryIndicator({
    super.key,
    required this.batteryLevel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: IconButton(
        icon: CustomPaint(
          size: const Size(28, 28),
          painter: BatteryPainter(batteryLevel: batteryLevel),
        ),
        tooltip: '${AppLocalizations.of(context)?.batteryLevel ?? 'Battery'}: $batteryLevel%',
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${AppLocalizations.of(context)?.batteryLevel ?? 'Battery'}: $batteryLevel%'),
            backgroundColor: batteryLevel >= 60
                ? Colors.green
                : batteryLevel >= 30
                    ? Colors.yellow
                    : Colors.red,
          ),
        ),
        splashColor: Colors.white.withOpacity(0.2),
        highlightColor: Colors.white.withOpacity(0.1),
        constraints: const BoxConstraints(
          minWidth: 44,
          minHeight: 44,
        ),
        padding: EdgeInsets.zero,
      ),
    );
  }
}
