import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'services/rust_bridge_service.dart';
import 'theme/blindspot_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String? initError;
  try {
    await FrbBlindspotGateway.initialize();
  } catch (err) {
    initError = err.toString();
  }
  runApp(BlindspotApp(initError: initError));
}

class BlindspotApp extends StatelessWidget {
  final String? initError;
  final BlindspotCoreGateway? gateway;

  const BlindspotApp({
    super.key,
    this.initError,
    this.gateway,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blindspot — Vietnamese Instrument Museum',
      debugShowCheckedModeBanner: false,
      theme: BlindspotTheme.light(),
      home: HomePage(
        gateway: gateway ?? FrbBlindspotGateway(),
        initialError: initError,
      ),
    );
  }
}
