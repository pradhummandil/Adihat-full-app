import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

//  Custom TextStyle Function
TextStyle style_({
  String fontFamily = 'Montserrat',
  FontWeight fontWeight = FontWeight.w900,
  double fontSize = 16.0,
  Color color = Colors.black,
  // NOTE: Remove this dangling parameter if not used
}) {
  return TextStyle(
    fontFamily: fontFamily,
    fontWeight: fontWeight,
    fontSize: fontSize,
    color: color,
  );
}

//  Responsive Size Config
class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width * 0.95;
    screenHeight = _mediaQueryData.size.height * 0.95;
  }
}

//  Permissions Logic
Future<bool> requestMicrophonePermission() async {
  var status = await Permission.microphone.request();
  return status.isGranted;
}

Future<bool> requestCameraPermission() async {
  var status = await Permission.camera.request();
  return status.isGranted;
}

Future<bool> requestAllPermissions() async {
  final mic = await requestMicrophonePermission();
  final cam = await requestCameraPermission();
  return mic && cam;
}
