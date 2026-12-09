const demoApiBaseUrl = 'https://example-campus-api.test';

String readApiBaseUrl() {
  const value = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: demoApiBaseUrl,
  );
  final uri = Uri.tryParse(value);
  if (uri == null ||
      uri.scheme != 'https' ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      uri.hasQuery ||
      uri.hasFragment) {
    throw const FormatException(
      'API_BASE_URL harus berupa alamat HTTPS tanpa kredensial, kueri, atau fragmen.',
    );
  }
  return value;
}
