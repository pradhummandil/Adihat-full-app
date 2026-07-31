import 'package:flutter/material.dart';

class DicomViewerWidget extends StatefulWidget {
  final List<String> imageUrls;
  final String studyDescription;

  const DicomViewerWidget({
    Key? key,
    required this.imageUrls,
    this.studyDescription = 'CT Chest High Resolution',
  }) : super(key: key);

  @override
  State<DicomViewerWidget> createState() => _DicomViewerWidgetState();
}

class _DicomViewerWidgetState extends State<DicomViewerWidget> {
  int _activeFrameIndex = 0;
  double _rotationDegrees = 0;
  bool _isInverted = false;
  bool _isFullscreen = false;
  bool _showMeasurementTool = false;
  double _brightness = 1.0;

  void _rotate() => setState(() => _rotationDegrees = (_rotationDegrees + 90) % 360);
  void _toggleInvert() => setState(() => _isInverted = !_isInverted);
  void _toggleFullscreen() => setState(() => _isFullscreen = !_isFullscreen);
  void _toggleMeasurement() => setState(() => _showMeasurementTool = !_showMeasurementTool);

  @override
  Widget build(BuildContext context) {
    final currentUrl = widget.imageUrls.isNotEmpty
        ? widget.imageUrls[_activeFrameIndex]
        : 'https://storage.adihat.health/dicom/previews/sample_ct.png';

    return Container(
      color: Colors.black,
      child: Column(
        children: [
          // Header Toolbar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.grey.shade900,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.studyDescription,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                ),
                Row(
                  children: [
                    IconButton(icon: const Icon(Icons.rotate_right, color: Colors.white, size: 20), onPressed: _rotate),
                    IconButton(
                      icon: Icon(Icons.invert_colors, color: _isInverted ? Colors.cyanAccent : Colors.white, size: 20),
                      onPressed: _toggleInvert,
                    ),
                    IconButton(
                      icon: Icon(Icons.straighten, color: _showMeasurementTool ? Colors.greenAccent : Colors.white, size: 20),
                      onPressed: _toggleMeasurement,
                    ),
                    IconButton(
                      icon: Icon(_isFullscreen ? Icons.fullscreen_exit : Icons.fullscreen, color: Colors.white, size: 20),
                      onPressed: _toggleFullscreen,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Main Interactive DICOM Viewport (Zoom / Pan / Invert)
          Expanded(
            child: Stack(
              children: [
                Center(
                  child: InteractiveViewer(
                    boundaryMargin: const EdgeInsets.all(20),
                    minScale: 0.5,
                    maxScale: 4.0,
                    child: Transform.rotate(
                      angle: _rotationDegrees * 3.1415926535 / 180,
                      child: ColorFiltered(
                        colorFilter: _isInverted
                            ? const ColorFilter.matrix([
                                -1, 0, 0, 0, 255,
                                0, -1, 0, 0, 255,
                                0, 0, -1, 0, 255,
                                0, 0, 0, 1, 0,
                              ])
                            : const ColorFilter.matrix([
                                1, 0, 0, 0, 0,
                                0, 1, 0, 0, 0,
                                0, 0, 1, 0, 0,
                                0, 0, 0, 1, 0,
                              ]),
                        child: Image.network(
                          currentUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.broken_image, color: Colors.white54, size: 48),
                                SizedBox(height: 8),
                                Text('DICOM Frame Preview', style: TextStyle(color: Colors.white54, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Measurement Ruler Simulation Overlay
                if (_showMeasurementTool)
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.greenAccent)),
                      child: const Row(
                        children: [
                          Icon(Icons.square_foot, color: Colors.greenAccent, size: 16),
                          SizedBox(width: 6),
                          Text('Distance: 42.5 mm', style: TextStyle(color: Colors.greenAccent, fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Bottom Frame Thumbnail Strip Selector
          if (widget.imageUrls.length > 1)
            Container(
              height: 60,
              color: Colors.black,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.imageUrls.length,
                itemBuilder: (context, index) {
                  final isSelected = index == _activeFrameIndex;

                  return GestureDetector(
                    onTap: () => setState(() => _activeFrameIndex = index),
                    child: Container(
                      width: 50,
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        border: Border.all(color: isSelected ? Colors.cyanAccent : Colors.white24, width: 2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text('${index + 1}', style: TextStyle(color: isSelected ? Colors.cyanAccent : Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
