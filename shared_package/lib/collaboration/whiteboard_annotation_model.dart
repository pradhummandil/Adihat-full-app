import 'package:flutter/material.dart';

enum AnnotationType { freehand, line, rectangle, circle, text, laserPointer }

class SharedAnnotationPoint {
  final double x;
  final double y;

  SharedAnnotationPoint(this.x, this.y);

  Map<String, dynamic> toJson() => {'x': x, 'y': y};
  factory SharedAnnotationPoint.fromJson(Map<String, dynamic> json) =>
      SharedAnnotationPoint((json['x'] as num).toDouble(), (json['y'] as num).toDouble());
}

class SharedWhiteboardAnnotation {
  final String annotationId;
  final String authorId;
  final String authorRole;
  final AnnotationType type;
  final List<SharedAnnotationPoint> points;
  final String strokeColorHex;
  final double strokeWidth;
  final String? textContent;

  SharedWhiteboardAnnotation({
    required this.annotationId,
    required this.authorId,
    required this.authorRole,
    required this.type,
    required this.points,
    this.strokeColorHex = '#DC2626',
    this.strokeWidth = 3.0,
    this.textContent,
  });

  Map<String, dynamic> toJson() => {
        'annotationId': annotationId,
        'authorId': authorId,
        'authorRole': authorRole,
        'type': type.name,
        'points': points.map((p) => p.toJson()).toList(),
        'strokeColorHex': strokeColorHex,
        'strokeWidth': strokeWidth,
        'textContent': textContent,
      };
}
