import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' as path;

class VoiceMoodDetector extends StatefulWidget {
  @override
  _VoiceMoodDetectorState createState() => _VoiceMoodDetectorState();
}

class _VoiceMoodDetectorState extends State<VoiceMoodDetector> {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecording = false;
  String? _filePath;
  String? _mood;

  @override
  void initState() {
    super.initState();
    _initRecorder();
  }
  Future<String?> uploadAudioFile(String filePath, String apiKey) async {
    final file = File(filePath);
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('https://api.assemblyai.com/v2/upload'),
    );

    request.headers['authorization'] = apiKey;
    request.files.add(await http.MultipartFile.fromPath('file', filePath));

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return responseData['upload_url'];
      } else {
        print("Upload failed: ${response.statusCode} ${response.body}");
        return null;
      }
    } catch (e) {
      print("Upload exception: $e");
      return null;
    }
  }

  Future<String?> analyzeMoodFromAssemblyAI(String audioUrl, String apiKey) async {
    final response = await http.post(
      Uri.parse('https://api.assemblyai.com/v2/transcript'),
      headers: {
        'authorization': apiKey,
        'content-type': 'application/json',
      },
      body: jsonEncode({
        'audio_url': audioUrl,
        'sentiment_analysis': true,
      }),
    );

    if (response.statusCode != 200) {
      print('Error creating transcript: ${response.body}');
      return null;
    }

    final transcriptId = jsonDecode(response.body)['id'];
    return transcriptId;
  }

  Future<String?> getSentimentResult(String transcriptId, String apiKey) async {
    while (true) {
      final response = await http.get(
        Uri.parse('https://api.assemblyai.com/v2/transcript/$transcriptId'),
        headers: {
          'authorization': apiKey,
        },
      );

      final data = jsonDecode(response.body);

      if (data['status'] == 'completed') {
        final sentiments = data['sentiment_analysis_results'];
        if (sentiments != null && sentiments.isNotEmpty) {
          return sentiments[0]['sentiment'];
        } else {
          return 'No mood detected';
        }
      } else if (data['status'] == 'error') {
        return 'Analysis failed';
      }

      await Future.delayed(Duration(seconds: 3));
    }
  }


  Future<void> _initRecorder() async {
    await Permission.microphone.request();
    await _recorder.openRecorder();
  }

  Future<void> _startRecording() async {
    final permissionGranted = await Permission.microphone.request();
    if (!permissionGranted.isGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Microphone permission denied.")),
      );
      return;
    }

    final dir = await getTemporaryDirectory();
    _filePath = '${dir.path}/voice.aac';

    await _recorder.startRecorder(toFile: _filePath, codec: Codec.aacADTS);

    setState(() {
      _isRecording = true;
      _mood = null;
    });
  }

  Future<void> _stopRecording() async {
    await _recorder.stopRecorder();
    setState(() {
      _isRecording = false;
    });
  }

  Future<void> _analyzeMood() async {
    const apiKey = '9a33227408cd464fbb45c00a74876d34';
    if (_isRecording) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please stop recording first.")),
      );
      return;
    }

    if (_filePath == null || !(await File(_filePath!).exists())) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("No recording found to analyze.")),
      );
      return;
    }

    setState(() {
      _mood = "Uploading audio...";
    });

    final uploadUrl = await uploadAudioFile(_filePath!, apiKey);
    if (uploadUrl == null) {
      setState(() => _mood = "Upload failed.");
      return;
    }

    setState(() {
      _mood = "Analyzing mood...";
    });

    final transcriptId = await analyzeMoodFromAssemblyAI(uploadUrl, apiKey);
    if (transcriptId == null) {
      setState(() => _mood = "Transcript creation failed.");
      return;
    }

    final sentiment = await getSentimentResult(transcriptId, apiKey);
    setState(() {
      _mood = sentiment ?? "Could not detect mood.";
    });
  }

  @override
  void dispose() {
    _recorder.closeRecorder();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Voice Mood Detector")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                _isRecording ? Icons.mic : Icons.mic_none,
                size: 80,
                color: _isRecording ? Colors.red : Colors.grey,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _isRecording ? _stopRecording : _startRecording,
                child: Text(_isRecording ? 'Stop Recording' : 'Start Recording'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _analyzeMood,
                child: Text('Analyze Mood'),
              ),
              const SizedBox(height: 20),
              if (_mood != null)
                Text(
                  "Detected Mood: $_mood",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
