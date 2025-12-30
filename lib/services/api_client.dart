import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient extends http.BaseClient {
  final Map<String, String> _headers = <String, String>{};
  final String _baseUrl = 'http://10.0.2.2:8000';

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    request.headers
      ..clear()
      ..addAll(<String, String>{'Content-Type': 'application/json'})
      ..addAll(_headers);
    return request.send();
  }

  Future<http.Response> getResponse(
    String endpoint, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
    String? baseUrl,
  }) async {
    if (headers != null) {
      _headers.addAll(headers);
    }
    return super.get(
      Uri.parse((baseUrl ?? _baseUrl) + endpoint),
      headers: headers,
    );
  }

  Future<http.Response> postResponse(
    String endpoint, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
    String? baseUrl,
  }) async {
    if (headers != null) {
      _headers.addAll(headers);
    }
    return super.post(
      Uri.parse((baseUrl ?? _baseUrl) + endpoint),
      headers: headers,
      body: body,
      encoding: encoding,
    );
  }

  Future<http.Response> putResponse(
    String endpoint, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
    String? baseUrl,
  }) async {
    if (headers != null) {
      _headers.addAll(headers);
    }
    return super.put(
      Uri.parse((baseUrl ?? _baseUrl) + endpoint),
      headers: headers,
      body: body,
      encoding: encoding,
    );
  }

  Future<http.Response> deleteResponse(
    String endpoint, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
    String? baseUrl,
  }) async {
    if (headers != null) {
      _headers.addAll(headers);
    }
    return super.delete(
      Uri.parse((baseUrl ?? _baseUrl) + endpoint),
      headers: headers,
      body: body,
      encoding: encoding,
    );
  }
}
