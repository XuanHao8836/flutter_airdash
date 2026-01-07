import 'package:airdash/interface/connect_screen.dart';
import 'package:airdash/ws_signaling.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const ProviderScope(child: App()));
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    WsSignaling().connect();

    var primaryColor = const Color.fromRGBO(150, 150, 250, 1);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
          useMaterial3: true),
      home: const ConnectScreen(),
    );
  }
}
