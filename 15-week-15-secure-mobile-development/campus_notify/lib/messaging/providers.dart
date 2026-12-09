import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/providers.dart';
import '../data/api_client.dart';
import '../features/auth/presentation/providers/auth_provider.dart';

final apiCertificatesProvider = Provider<List<List<int>>>((ref) => const []);

// Wiring infrastruktur bersama; tidak dipanggil langsung oleh halaman fitur.
final apiClientProvider = Provider<Dio>((ref) {
  final dio = buildApiClient(
    ref.watch(tokenStoreProvider),
    ref.watch(authRepositoryProvider),
    certificates: ref.watch(apiCertificatesProvider),
  );
  ref.onDispose(() => dio.close());
  return dio;
});
