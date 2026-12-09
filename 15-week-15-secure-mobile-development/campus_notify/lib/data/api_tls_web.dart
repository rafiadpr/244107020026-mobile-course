import 'package:dio/dio.dart';

void configurePinnedTls(Dio dio, List<List<int>> _) {
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) => handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.badCertificate,
          message: 'Certificate pinning API ini memerlukan aplikasi native.',
        ),
      ),
    ),
  );
}
