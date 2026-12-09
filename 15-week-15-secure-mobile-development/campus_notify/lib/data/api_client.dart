import 'package:dio/dio.dart';

import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/data/datasources/token_store.dart';
import 'api_config.dart';
import 'api_tls_web.dart' if (dart.library.io) 'api_tls_io.dart';

Dio buildApiClient(
  TokenStore store,
  AuthRepository auth, {
  List<List<int>> certificates = const [],
}) {
  final baseUrl = readApiBaseUrl();
  final origin = Uri.parse(baseUrl).origin;
  final dio = Dio(BaseOptions(baseUrl: baseUrl));
  configurePinnedTls(dio, certificates);
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final uri = options.uri;
        if (uri.scheme != 'https' ||
            uri.host.isEmpty ||
            uri.userInfo.isNotEmpty ||
            uri.origin != origin) {
          return handler.reject(
            DioException(
              requestOptions: options,
              message:
                  'Permintaan harus memakai alamat HTTPS API Campus Notify.',
            ),
          );
        }
        options.followRedirects = false;
        final String? access;
        try {
          access = await store.readAccess();
        } catch (_) {
          return handler.reject(
            DioException(
              requestOptions: options,
              message: 'Penyimpanan sesi tidak tersedia.',
            ),
          );
        }
        if (access != null) {
          options.headers['Authorization'] = 'Bearer $access';
        }
        handler.next(options);
      },
      onError: (e, handler) async {
        if (e.response?.statusCode != 401 ||
            e.requestOptions.extra['isRetry'] == true) {
          return handler.next(e);
        }
        try {
          final refresh = await store.readRefresh();
          if (refresh != null) {
            final result = await auth.refresh(refresh);
            final renewed = result.access;
            if (result.failure == null && renewed != null) {
              await store.save(access: renewed, refresh: refresh);
              e.requestOptions.extra['isRetry'] = true;
              final retry = await dio.fetch(e.requestOptions);
              return handler.resolve(retry);
            }
          }
        } catch (_) {
          // Kegagalan memperbarui sesi diteruskan sebagai respons 401 awal.
        }

        try {
          await store.clear();
        } catch (_) {
          return handler.next(
            DioException(
              requestOptions: e.requestOptions,
              message: 'Penyimpanan sesi tidak tersedia.',
            ),
          );
        }
        handler.next(e);
      },
    ),
  );
  return dio;
}
