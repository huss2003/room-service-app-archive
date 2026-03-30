import 'package:room_service_app/core/di/di.dart';
import 'package:room_service_app/core/networking/http_client.dart';
import 'package:room_service_app/data/dataSources/local_data_source.dart';

/// Use [ApiClient] where we have tokenize API calls
class ApiClient extends HttpClient {
  ApiClient()
      : super(
          baseUrl: HttpClient.finalBaseUrl,
          baseHeaders: <String, String>{
            'Content-Type': 'application/json',
          },
        ) {
    updateToken();
  }

  void updateToken() {
    String apiToken =
        Injector.resolve<LocalDataSource>().getUserModel()?.token ?? "";
    baseHeaders["Authorization"] = "Bearer $apiToken";
  }
}

/// Use [CommonClient] where we have non-tokenize API calls
class CommonClient extends HttpClient {
  CommonClient()
      : super(
          baseUrl: HttpClient.finalBaseUrl,
          baseHeaders: <String, String>{
            'content-type': 'application/json',
            'accept': '*',
          },
        );
}
