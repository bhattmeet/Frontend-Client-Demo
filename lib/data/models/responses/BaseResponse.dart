import 'package:flutter/material.dart';

class BaseResponse<T> {
  final String message;
  final String response;
  final int code;
  final T? data;

  BaseResponse({
    required this.message,
    required this.response,
    required this.code,
    this.data,
  });

  factory BaseResponse.fromJson(
      Map<String, dynamic> json,
      T Function(dynamic) fromJsonT
  ) {
    dynamic rawData = json['data'];
    T? parsedData;

    try {
      // Check if this is an error response (no data field)
      if (rawData == null && json['response'] == 'failed') {
        // For error responses, don't try to parse data
        parsedData = null;
      } else if (T.toString().startsWith('List<')) {
        if (rawData is List) {
          parsedData = fromJsonT(rawData);
        } else if (rawData is Map<String, dynamic>) {
          parsedData = fromJsonT([rawData]);
        } else if (rawData == null) {
          parsedData = fromJsonT([]);
        }
      } else {
        parsedData = fromJsonT(rawData);
      }
    } catch (e, stack) {
      debugPrint("❌ BaseResponse parsing error: $e");
      debugPrint("📌 Stack trace: $stack");
      parsedData = null;
    }

    return BaseResponse<T>(
      message: json['message']?.toString() ?? '',
      response: json['response']?.toString() ?? '',
      code: int.tryParse(json['code']?.toString() ?? '') ?? 0,
      data: parsedData,
    );
  }
}