import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'core/debug_log.dart';
import 'features/announcements/presentation/providers/fcm_provider.dart';
import 'messaging/providers.dart';
import 'routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    // Hapus salinan token yang pernah disimpan di luar SDK Firebase.
    await const FlutterSecureStorage().delete(key: 'fcm_device_token');
  } catch (_) {
    logDebugEvent('Salinan token lama gagal dihapus.');
  }
  try {
    await Firebase.initializeApp();
  } catch (_) {
    logDebugEvent('Firebase belum siap.');
  }

  final certificates = await Future.wait([
    rootBundle.load('assets/certs/api_ca.pem'),
    rootBundle.load('assets/certs/api_ca_backup.pem'),
  ]);
  runApp(
    ProviderScope(
      overrides: [
        apiCertificatesProvider.overrideWithValue([
          for (final certificate in certificates)
            certificate.buffer.asUint8List(
              certificate.offsetInBytes,
              certificate.lengthInBytes,
            ),
        ]),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    // Inisialisasi listener navigasi FCM setelah frame UI pertama siap
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final repository = ref.read(announcementRepositoryProvider);
      final router = ref.read(routerProvider);

      void navigate(String route) {
        router.go(route);
      }

      // Handler Foreground & Background
      final listening = repository.listenNotifications(navigate);
      if (listening.failure != null) {
        logDebugEvent('Pemantauan notifikasi gagal dimulai.');
      }

      // Handler Terminated (cold-start)
      repository.handleInitialNotification(navigate).then((result) {
        if (result.failure != null) {
          logDebugEvent('Notifikasi awal gagal dibuka.');
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Campus Notify',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
