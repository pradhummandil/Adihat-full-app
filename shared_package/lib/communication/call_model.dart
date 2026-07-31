class SharedCallModel {
  final String callId;
  final String conversationId;
  final String callerId;
  final String receiverId;
  final String callType; // audio, video
  final String status; // initiated, ringing, connected, ended, missed
  final String startTime;
  final String? endTime;

  SharedCallModel({
    required this.callId,
    required this.conversationId,
    required this.callerId,
    required this.receiverId,
    required this.callType,
    required this.status,
    required this.startTime,
    this.endTime,
  });

  Map<String, dynamic> toJson() => {
        'callId': callId,
        'conversationId': conversationId,
        'callerId': callerId,
        'receiverId': receiverId,
        'callType': callType,
        'status': status,
        'startTime': startTime,
        'endTime': endTime,
      };

  factory SharedCallModel.fromJson(Map<String, dynamic> json) => SharedCallModel(
        callId: json['callId'] ?? '',
        conversationId: json['conversationId'] ?? '',
        callerId: json['callerId'] ?? '',
        receiverId: json['receiverId'] ?? '',
        callType: json['callType'] ?? 'audio',
        status: json['status'] ?? 'initiated',
        startTime: json['startTime'] ?? DateTime.now().toIso8601String(),
        endTime: json['endTime'],
      );
}
