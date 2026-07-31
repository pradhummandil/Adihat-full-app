import 'package:flutter/material.dart';
import '../collaboration/whiteboard_annotation_model.dart';

class MedicalWhiteboardWidget extends StatefulWidget {
  final String? backgroundImageUrl;
  final bool isLaserActive;

  const MedicalWhiteboardWidget({
    Key? key,
    this.backgroundImageUrl,
    this.isLaserActive = false,
  }) : super(key: key);

  @override
  State<MedicalWhiteboardWidget> createState() => _MedicalWhiteboardWidgetState();
}

class _MedicalWhiteboardWidgetState extends State<MedicalWhiteboardWidget> {
  final List<List<Offset>> _strokes = [];
  List<Offset> _currentStroke = [];
  Offset? _laserPosition;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (details) {
        setState(() {
          if (widget.isLaserActive) {
            _laserPosition = details.localPosition;
          } else {
            _currentStroke = [details.localPosition];
            _strokes.add(_currentStroke);
          }
        });
      },
      onPanUpdate: (details) {
        setState(() {
          if (widget.isLaserActive) {
            _laserPosition = details.localPosition;
          } else {
            _currentStroke.add(details.localPosition);
          }
        });
      },
      onPanEnd: (_) {
        setState(() {
          _laserPosition = null;
        });
      },
      child: Stack(
        children: [
          // Background Medical / Radiology Image Container
          Container(
            color: Colors.black,
            child: widget.backgroundImageUrl != null
                ? Center(
                    child: Text(
                      'Radiology DICOM Scan (${widget.backgroundImageUrl})',
                      style: const TextStyle(color: Colors.white54, fontSize: 13),
                    ),
                  )
                : const Center(
                    child: Text(
                      'Medical Consultation Whiteboard',
                      style: TextStyle(color: Colors.white24, fontSize: 16),
                    ),
                  ),
          ),

          // Custom Painter Drawing Layer
          CustomPaint(
            size: Size.infinite,
            painter: _WhiteboardPainter(_strokes, _laserPosition),
          ),
        ],
      ),
    );
  }
}

class _WhiteboardPainter extends CustomPainter {
  final List<List<Offset>> strokes;
  final Offset? laserPosition;

  _WhiteboardPainter(this.strokes, this.laserPosition);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFDC2626)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.5;

    for (final stroke in strokes) {
      for (int i = 0; i < stroke.length - 1; i++) {
        canvas.drawLine(stroke[i], stroke[i + 1], paint);
      }
    }

    if (laserPosition != null) {
      final laserPaint = Paint()
        ..color = Colors.redAccent
        ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 8);
      canvas.drawCircle(laserPosition!, 10, laserPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
