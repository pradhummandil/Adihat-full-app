import 'package:flutter/material.dart';
import 'speech_engine.dart';
import 'voice_assistant.dart';

/// Full Interactive Enterprise Voice AI Console & Floating Assistant Widget
class VoiceAssistantWidget extends StatefulWidget {
  final String patientId;
  final String userRole;

  const VoiceAssistantWidget({
    super.key,
    this.patientId = 'PADHE35100',
    this.userRole = 'patient',
  });

  static Future<void> showVoiceAssistantModal(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const VoiceAssistantWidget(),
    );
  }

  @override
  State<VoiceAssistantWidget> createState() => _VoiceAssistantWidgetState();
}

class _VoiceAssistantWidgetState extends State<VoiceAssistantWidget> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  MultilingualLanguage _selectedLanguage = EnterpriseVoiceAssistant.supportedLanguages[0];
  bool _isListening = false;
  bool _isOffline = false;
  String _transcript = '';
  VoiceAssistantResponse? _assistantResponse;
  DoctorDictationResult? _dictationResult;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleListening() {
    if (_isListening) {
      _stopListening();
    } else {
      _startListening();
    }
  }

  void _startListening() {
    setState(() {
      _isListening = true;
      _transcript = 'Listening in ${_selectedLanguage.name}...';
    });

    EnterpriseSpeechEngine.setOfflineMode(_isOffline);
    final stream = EnterpriseSpeechEngine.listenToSpeech(
      languageCode: _selectedLanguage.code,
    );

    stream.listen((result) async {
      if (mounted) {
        setState(() {
          _transcript = result.text;
          _isListening = false;
        });

        if (_tabController.index == 1) {
          // Doctor Dictation Mode
          final dictRes = await EnterpriseVoiceAssistant.processDoctorDictation(
            result.text,
            patientId: widget.patientId,
          );
          if (mounted) setState(() => _dictationResult = dictRes);
        } else {
          // Patient Assistant / Commands Mode
          final aiRes = await EnterpriseVoiceAssistant.processPatientVoiceInput(
            result.text,
            patientId: widget.patientId,
            languageCode: _selectedLanguage.code,
            isOffline: _isOffline,
          );
          if (mounted) setState(() => _assistantResponse = aiRes);
        }
      }
    });
  }

  void _stopListening() async {
    await EnterpriseSpeechEngine.stopListening();
    if (mounted) setState(() => _isListening = false);
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return Container(
      height: mediaQuery.size.height * 0.85,
      decoration: const BoxDecoration(
        color: Color(0xFF0F172A),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Drag handle
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(height: 12),

          // Header with Language & Offline Toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.record_voice_over, color: Colors.cyanAccent),
                    SizedBox(width: 8),
                    Text('Enterprise Voice AI', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                Row(
                  children: [
                    // Language Selector Dropdown
                    DropdownButton<MultilingualLanguage>(
                      value: _selectedLanguage,
                      dropdownColor: const Color(0xFF1E293B),
                      underline: const SizedBox(),
                      icon: const Icon(Icons.language, color: Colors.white70, size: 18),
                      items: EnterpriseVoiceAssistant.supportedLanguages
                          .map((lang) => DropdownMenuItem(
                                value: lang,
                                child: Text('${lang.flagEmoji} ${lang.name}', style: const TextStyle(color: Colors.white, fontSize: 12)),
                              ))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedLanguage = val);
                      },
                    ),
                    const SizedBox(width: 8),

                    // Offline Fallback Switch
                    GestureDetector(
                      onTap: () => setState(() => _isOffline = !_isOffline),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _isOffline ? Colors.amber.shade900.withValues(alpha: 0.4) : Colors.green.shade900.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: _isOffline ? Colors.amber : Colors.green),
                        ),
                        child: Row(
                          children: [
                            Icon(_isOffline ? Icons.wifi_off : Icons.wifi, size: 12, color: _isOffline ? Colors.amber : Colors.greenAccent),
                            const SizedBox(width: 4),
                            Text(_isOffline ? 'OFFLINE' : 'ONLINE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: _isOffline ? Colors.amber : Colors.greenAccent)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Tab Bar
          TabBar(
            controller: _tabController,
            indicatorColor: Colors.cyanAccent,
            labelColor: Colors.cyanAccent,
            unselectedLabelColor: Colors.white54,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            tabs: const [
              Tab(text: 'Patient Assistant'),
              Tab(text: 'Doctor Dictation'),
              Tab(text: 'Voice Commands'),
            ],
          ),

          const Divider(color: Colors.white12, height: 1),

          // Main Voice Interaction Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAssistantTab(),
                _buildDictationTab(),
                _buildCommandsTab(),
              ],
            ),
          ),

          // Animated Pulsing Microphone Controls
          Container(
            padding: const EdgeInsets.all(20),
            color: const Color(0xFF1E293B),
            child: Column(
              children: [
                GestureDetector(
                  onTap: _toggleListening,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.all(_isListening ? 24 : 18),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: _isListening
                            ? [Colors.redAccent, Colors.pinkAccent]
                            : [const Color(0xFF0284C7), const Color(0xFF0369A1)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (_isListening ? Colors.redAccent : Colors.cyanAccent).withValues(alpha: 0.4),
                          blurRadius: _isListening ? 20 : 10,
                          spreadRadius: _isListening ? 6 : 2,
                        ),
                      ],
                    ),
                    child: Icon(
                      _isListening ? Icons.mic : Icons.mic_none,
                      size: 36,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _isListening ? 'Listening... Speak now' : 'Tap Microphone to Speak (${_selectedLanguage.name})',
                  style: TextStyle(
                    color: _isListening ? Colors.pinkAccent : Colors.white70,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAssistantTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Spoken transcript card
        if (_transcript.isNotEmpty) ...[
          const Text('Your Speech:', style: TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white12),
            ),
            child: Text(_transcript, style: const TextStyle(color: Colors.white, fontSize: 14)),
          ),
          const SizedBox(height: 16),
        ],

        // Gemini AI Response Card
        if (_assistantResponse != null) ...[
          const Text('Voice AI Response:', style: TextStyle(color: Colors.cyanAccent, fontSize: 11, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.cyanAccent.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.smart_toy, color: Colors.cyanAccent, size: 18),
                        SizedBox(width: 6),
                        Text('GEMINI HEALTH AI', style: TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                    if (_assistantResponse!.isOfflineFallback)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: Colors.amber.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(4)),
                        child: const Text('Offline Response', style: TextStyle(color: Colors.amber, fontSize: 9, fontWeight: FontWeight.bold)),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(_assistantResponse!.textResponse, style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.4)),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDictationTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Doctor Medical SOAP Dictation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 4),
        const Text('Speak clinical observations to generate formatted SOAP notes with ICD-10 coding.', style: TextStyle(color: Colors.white54, fontSize: 12)),
        const SizedBox(height: 16),

        if (_dictationResult != null) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.green.withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('SOAP Clinical Note', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 15)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: Colors.green.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(6)),
                      child: Text('ICD-10: ${_dictationResult!.detectedICDCodes.join(', ')}', style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 11)),
                    ),
                  ],
                ),
                const Divider(color: Colors.white10, height: 20),
                _buildSoapSection('S - Subjective', _dictationResult!.subjective),
                const SizedBox(height: 8),
                _buildSoapSection('O - Objective', _dictationResult!.objective),
                const SizedBox(height: 8),
                _buildSoapSection('A - Assessment', _dictationResult!.assessment),
                const SizedBox(height: 8),
                _buildSoapSection('P - Plan', _dictationResult!.plan),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSoapSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 2),
        Text(content, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }

  Widget _buildCommandsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Voice Command Shortcuts', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        _buildSampleCommandTile('"Show my lab results"', 'Navigates to diagnostic lab timeline'),
        _buildSampleCommandTile('"Log 500 mL water"', 'Updates hydration tracking'),
        _buildSampleCommandTile('"Schedule appointment with Dr. John"', 'Opens appointment booking'),
        _buildSampleCommandTile('"Emergency SOS Dispatch"', 'Triggers immediate ambulance broadcast'),
      ],
    );
  }

  Widget _buildSampleCommandTile(String cmd, String action) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(cmd, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 13)),
          Text(action, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }
}
