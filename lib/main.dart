import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'data/doc_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await DocStore.open();
  runApp(
    ProviderScope(
      overrides: [docStoreProvider.overrideWithValue(store)],
      child: const MoonbowApp(),
    ),
  );
}
