import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

void configurePinnedTls(Dio dio, List<List<int>> certificates) {
  final context = SecurityContext(withTrustedRoots: false);
  for (final certificate in certificates) {
    // iOS menerima satu sertifikat DER per pemanggilan.
    final bytes = Platform.isIOS
        ? base64.decode(
            const LineSplitter()
                .convert(ascii.decode(certificate))
                .where((line) => !line.startsWith('-----'))
                .join(),
          )
        : certificate;
    context.setTrustedCertificatesBytes(bytes);
  }
  dio.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: () => HttpClient(context: context),
  );
}
