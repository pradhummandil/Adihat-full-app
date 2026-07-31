import 'package:flutter/material.dart';
import 'imaging_models.dart';

/// Full Interactive PACS Medical Imaging Workspace Console Widget
class DicomViewerWorkspaceWidget extends StatefulWidget {
  final String patientId;
  final String studyInstanceUid;

  const DicomViewerWorkspaceWidget({
    super.key,
    this.patientId = 'PADHE35100',
    this.studyInstanceUid = '1.2.840.113619.2.55.3.28311',
  });

  @override
  State<DicomViewerWorkspaceWidget> createState() => _DicomViewerWorkspaceWidgetState();
}

class _DicomViewerWorkspaceWidgetState extends State<DicomViewerWorkspaceWidget> with SingleTickerProviderStateMixin {
  late TabController _modalityTabController;
  double _zoomScale = 1.0;
  String _activePreset = 'Soft Tissue';
  int _windowWidth = 400;
  int _windowCenter = 40;

  bool _isCaliperActive = false;
  bool _isAiAnalysisRunning = false;
  AiImagingAnalysisResult? _aiResult;
  final List<DicomAnnotationItem> _annotations = [];

  final DicomMetadataHeader _metadata = DicomMetadataHeader(
    studyInstanceUid: '1.2.840.113619.2.55.3.28311',
    patientName: 'Robert Chen',
    patientId: 'PADHE35100',
    modality: 'CT',
    institutionName: 'ADIHAT Central Hospital PACS Suite 4',
    studyDate: '28/07/2026',
    kvp: '120 kVp',
    exposure: '200 mA',
    sliceThickness: '1.25 mm',
    matrixSize: '512 x 512',
    windowCenter: 40,
    windowWidth: 400,
    wadoRsUrl: 'https://pacs.adihat.health/wado-rs/studies/1.2.840.113619.2.55.3.28311',
  );

  @override
  void initState() {
    super.initState();
    _modalityTabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _modalityTabController.dispose();
    super.dispose();
  }

  void _applyWindowPreset(String preset, int ww, int wc) {
    setState(() {
      _activePreset = preset;
      _windowWidth = ww;
      _windowCenter = wc;
    });
  }

  void _runAiAnalysis() async {
    setState(() => _isAiAnalysisRunning = true);
    await Future.delayed(const Duration(milliseconds: 1200));

    if (mounted) {
      setState(() {
        _isAiAnalysisRunning = false;
        _aiResult = AiImagingAnalysisResult(
          analysisId: 'AI-SCAN-8812',
          studyUid: widget.studyInstanceUid,
          detectedAnomalies: [
            {'label': 'Subpleural Nodule (4.2 mm)', 'confidence': 0.94, 'location': 'Right Upper Lobe'},
            {'label': 'Mild Atelectasis', 'confidence': 0.88, 'location': 'Left Lung Base'},
          ],
          confidenceScore: 0.96,
          findingsSummary: 'Automated radiomics analysis detected a 4.2mm subpleural nodule in the right upper lobe. No acute consolidation or pneumothorax.',
          recommendation: 'Recommend follow-up low-dose HRCT in 6 months as per Fleischner Society guidelines.',
        );
      });
    }
  }

  void _addCaliperMeasurement() {
    final ann = DicomAnnotationItem(
      annotationId: 'ANN-${DateTime.now().millisecondsSinceEpoch}',
      type: 'distance',
      label: 'Lesion Caliper Line ${_annotations.length + 1}',
      measurementValue: '14.2 mm (Density: +42 HU)',
      createdAt: DateTime.now(),
    );
    setState(() => _annotations.add(ann));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Caliper measurement added to study!')),
    );
  }

  void _showDicomMetadataDrawer() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.notes, color: Colors.cyanAccent),
                  SizedBox(width: 8),
                  Text('DICOM Header Tags Inspector', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              const Divider(color: Colors.white10, height: 20),
              _buildTagRow('(0010,0010) Patient Name', _metadata.patientName),
              _buildTagRow('(0010,0020) Patient ID', _metadata.patientId),
              _buildTagRow('(0008,0060) Modality', _metadata.modality),
              _buildTagRow('(0008,0080) Institution', _metadata.institutionName),
              _buildTagRow('(0018,0060) KVP', _metadata.kvp),
              _buildTagRow('(0018,1152) Exposure', _metadata.exposure),
              _buildTagRow('(0018,0050) Slice Thickness', _metadata.sliceThickness),
              _buildTagRow('(0028,0010) Matrix Size', _metadata.matrixSize),
              _buildTagRow('(0028,1050) Window Center (WC)', '$_windowCenter'),
              _buildTagRow('(0028,1051) Window Width (WW)', '$_windowWidth'),
              _buildTagRow('WADO-RS Endpoint', _metadata.wadoRsUrl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTagRow(String tag, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(tag, style: const TextStyle(color: Colors.white54, fontSize: 11)),
          Text(value, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 11)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090D16),
      appBar: AppBar(
        title: const Text('PACS Medical Imaging Workspace', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E293B),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.cyanAccent),
            tooltip: 'DICOM Tags',
            onPressed: _showDicomMetadataDrawer,
          ),
        ],
        bottom: TabBar(
          controller: _modalityTabController,
          indicatorColor: Colors.cyanAccent,
          labelColor: Colors.cyanAccent,
          unselectedLabelColor: Colors.white54,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          tabs: const [
            Tab(text: 'X-Ray (DX)'),
            Tab(text: 'CT Scan'),
            Tab(text: 'MRI 3T'),
            Tab(text: 'Ultrasound'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Toolbar Controls Bar (Zoom, Window Level, Caliper, AI)
          Container(
            color: const Color(0xFF1E293B),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  // Zoom Controls
                  const Icon(Icons.zoom_in, color: Colors.white70, size: 18),
                  Slider(
                    value: _zoomScale,
                    min: 0.5,
                    max: 5.0,
                    activeColor: Colors.cyanAccent,
                    onChanged: (val) => setState(() => _zoomScale = val),
                  ),
                  Text('${(_zoomScale * 100).toInt()}%', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 16),

                  // Window Leveling Presets
                  _buildPresetChip('Soft Tissue', 400, 40),
                  _buildPresetChip('Lung', 1500, -600),
                  _buildPresetChip('Bone', 2000, 300),
                  _buildPresetChip('Brain', 80, 40),
                  const SizedBox(width: 16),

                  // Measurement Caliper Tool Button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isCaliperActive ? Colors.cyan : Colors.blue.shade900,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    ),
                    onPressed: () {
                      setState(() => _isCaliperActive = !_isCaliperActive);
                      _addCaliperMeasurement();
                    },
                    icon: const Icon(Icons.straighten, size: 14),
                    label: const Text('Add Measurement', style: TextStyle(fontSize: 11, color: Colors.white)),
                  ),
                  const SizedBox(width: 8),

                  // AI Radiomics Button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.purple.shade700),
                    onPressed: _runAiAnalysis,
                    icon: const Icon(Icons.auto_awesome, size: 14),
                    label: Text(_isAiAnalysisRunning ? 'Analyzing...' : 'Run Gemini AI Analysis', style: const TextStyle(fontSize: 11, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),

          // Main Viewport Display Surface
          Expanded(
            child: Stack(
              children: [
                Center(
                  child: Transform.scale(
                    scale: _zoomScale,
                    child: Container(
                      width: 320,
                      height: 380,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white24, width: 2),
                        boxShadow: const [
                          BoxShadow(color: Colors.cyanAccent, blurRadius: 10, spreadRadius: -4),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(_getModalityIcon(_modalityTabController.index), size: 80, color: Colors.white70),
                          const SizedBox(height: 12),
                          const Text('DICOM Viewport Frame 01/32', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                          const SizedBox(height: 4),
                          Text('WW: $_windowWidth  WC: $_windowCenter • Zoom: ${(_zoomScale * 100).toInt()}%', style: const TextStyle(color: Colors.white54, fontSize: 10)),
                        ],
                      ),
                    ),
                  ),
                ),

                // AI Anomaly Bounding Box Overlay
                if (_aiResult != null)
                  Positioned(
                    top: 140,
                    left: MediaQuery.of(context).size.width * 0.35,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.redAccent, width: 2),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.warning, color: Colors.redAccent, size: 12),
                              SizedBox(width: 4),
                              Text('AI DETECTED ANOMALY', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 10)),
                            ],
                          ),
                          Text(_aiResult!.detectedAnomalies.first['label'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),

                // Annotations overlay list
                if (_annotations.isNotEmpty)
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: const Color(0xFF1E293B).withValues(alpha: 0.9), borderRadius: BorderRadius.circular(10)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: _annotations.map((a) => Text('• ${a.label}: ${a.measurementValue}', style: const TextStyle(color: Colors.cyanAccent, fontSize: 10))).toList(),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // AI Radiomics Impression Summary Card
          if (_aiResult != null) ...[
            Container(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFF1F2937),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.auto_awesome, color: Colors.purpleAccent, size: 18),
                          SizedBox(width: 6),
                          Text('GEMINI AI RADIOMICS FINDINGS', style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                        ],
                      ),
                      Text('Precision Score: ${(_aiResult!.confidenceScore * 100).toInt()}%', style: const TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold, fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(_aiResult!.findingsSummary, style: const TextStyle(color: Colors.white, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text('Recommendation: ${_aiResult!.recommendation}', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPresetChip(String label, int ww, int wc) {
    final isSelected = _activePreset == label;
    return GestureDetector(
      onTap: () => _applyWindowPreset(label, ww, wc),
      child: Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.cyanAccent : Colors.white10,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }

  IconData _getModalityIcon(int index) {
    switch (index) {
      case 0:
        return Icons.medical_services;
      case 1:
        return Icons.scanner;
      case 2:
        return Icons.grain;
      case 3:
        return Icons.waves;
      default:
        return Icons.biotech;
    }
  }
}
