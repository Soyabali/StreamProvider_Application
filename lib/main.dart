// ─── STEP 5 : ENTRY POINT ────────────────────────────────────────────────────
// ProviderScope is REQUIRED by Riverpod – it must wrap the entire widget tree.
// Everything else stays minimal; all logic lives in its own layer.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'ui/post_screen.dart';

void main() {
  runApp(
    // ← Riverpod needs this at the root
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StreamProvider Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const PostScreen(), // ← our UI layer
    );
  }
}
