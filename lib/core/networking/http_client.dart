import 'dart:convert';

import 'package:dio/dio.dart';

class SHttpResponse {
  late int status;
  late String message;
  late Map<String, dynamic> data;
  late String token;

  SHttpResponse.fromJson(Map<String, dynamic> json) {
    status = json["status"] ?? 0;
    message = json["message"] ?? "";
    if (json.containsKey("data")) {
      data = json["data"];
    }
    if (json.containsKey("token")) {
      data["token"] = json["token"];
    }
  }

  String get errorMessage => message;

  bool isSuccess() => status >= 200 && status < 300;
}

class SHttpException implements Exception {
  int? code;
  String? message;

  SHttpException(this.code, this.message);
}

class HttpClient {
  static const String masterBaseUrl = "roomserviceadmin.babjisoftech.com";
  static String finalBaseUrl = "$masterBaseUrl/API/";

  final Dio dio = Dio();

  final String baseUrl;
  final Map<String, String> baseHeaders;

  HttpClient({
    required this.baseUrl,
    required this.baseHeaders,
  });

  Uri getUrl(String endpoint, {Map<String, String>? queryParams}) {
    List<String> paths = baseUrl.split("/");
    String endpointPath = "";
    String domain = "";
    if (paths.isNotEmpty) {
      domain = paths[0];
      if (paths.length > 1) {
        paths.removeAt(0);
        endpointPath = paths.join("/");
      }
    }

    return Uri.https(domain, "$endpointPath$endpoint", queryParams);
  }

  Future<T> get<T>(
      String path, {
        required T Function(Map<String, dynamic> response) parser,
        Map<String, String>? headers,
        Map<String, String>? queryParams,
        Map<String, dynamic>? body,
      }) async {
    var finalHeaders = Map<String, String>.from(baseHeaders);

    if (headers != null) {
      finalHeaders.addAll(headers);
    }

    Response httpResponse = await dio.get(
        getUrl(path, queryParams: queryParams).toString(),
        options: Options(
          headers: finalHeaders,
        ),
        data: json.encode(body ?? {})
    );

    try {
      // SHttpResponse response = SHttpResponse.fromJson(
      //   httpResponse.data as Map<String, dynamic>,
      // );
      //
      // if (!response.isSuccess()) {
      //   throw SHttpException(
      //     httpResponse.statusCode,
      //     response.message,
      //   );
      // }
      //
      // return parser(httpResponse.data);
      return parser(httpResponse.data as Map<String, dynamic>);
    } catch (e) {
      String errorMessage = "Response Format Exception";
      if (e is SHttpException && e.message != null) {
        errorMessage = e.message!;
      }
      throw SHttpException(-1, errorMessage);
    }
  }

  Future<T> post<T>(
      String path, {
        required T Function(Map<String, dynamic> response) parser,
        Map<String, String>? headers,
        Map<String, String>? queryParams,
        Map<String, dynamic>? body,
        List<Map<String, dynamic>>? bodyList,
      }) async {
    var finalHeaders = Map<String, String>.from(baseHeaders);

    if (headers != null) {
      finalHeaders.addAll(headers);
    }

    Response httpResponse = await dio.post(
      getUrl(path, queryParams: queryParams).toString(),
      options: Options(headers: finalHeaders),
      data: bodyList != null ? json.encode(bodyList) : json.encode(body ?? {}),
    );

    print('body: [${httpResponse.data}]');

    try {
      // SHttpResponse response = SHttpResponse.fromJson(
      //   httpResponse.data as Map<String, dynamic>,
      // );
      //
      // if (!response.isSuccess()) {
      //   throw SHttpException(
      //     httpResponse.statusCode,
      //     response.message,
      //   );
      // }
      //
      // return parser(httpResponse.data);
      return parser(httpResponse.data as Map<String, dynamic>);
    } catch (e) {
      String errorMessage = "Response Format Exception";
      if (e is SHttpException && e.message != null) {
        errorMessage = e.message!;
      }
      throw SHttpException(-1, errorMessage);
    }
  }
}

