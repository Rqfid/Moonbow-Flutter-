import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

/// Penyimpanan dokumen kunci → JSON, setara localStorage di versi web.
///
/// Fase 1: SQLite biasa. Fase berikutnya: SQLCipher dan tabel ternormalisasi
/// per fitur, dengan antarmuka yang sama untuk layar-layar yang sudah dipindahkan.
class DocStore {
  DocStore._(this._db);

  final Database _db;

  static Future<DocStore> open() async {
    final dir = await getApplicationSupportDirectory();
    await dir.create(recursive: true);
    final db = sqlite3.open(p.join(dir.path, 'moonbow.db'));
    db.execute('''
      CREATE TABLE IF NOT EXISTS docs (
        key TEXT PRIMARY KEY NOT NULL,
        json TEXT NOT NULL,
        updated_at INTEGER NOT NULL
      )
    ''');
    return DocStore._(db);
  }

  /// Membaca satu dokumen. Mengembalikan null jika belum ada atau rusak.
  Object? read(String key) {
    final rows = _db.select('SELECT json FROM docs WHERE key = ?', [key]);
    if (rows.isEmpty) return null;
    try {
      return jsonDecode(rows.first['json'] as String);
    } on FormatException {
      return null;
    }
  }

  void write(String key, Object? value) {
    _db.execute(
      'INSERT INTO docs (key, json, updated_at) VALUES (?, ?, ?) '
      'ON CONFLICT(key) DO UPDATE SET '
      'json = excluded.json, updated_at = excluded.updated_at',
      [key, jsonEncode(value), DateTime.now().millisecondsSinceEpoch],
    );
  }

  void remove(String key) {
    _db.execute('DELETE FROM docs WHERE key = ?', [key]);
  }

  List<String> keys() {
    return _db
        .select('SELECT key FROM docs ORDER BY key')
        .map((row) => row['key'] as String)
        .toList();
  }

  void close() => _db.dispose();
}

/// Di-override dengan instance asli di main().
final docStoreProvider = Provider<DocStore>(
  (ref) => throw UnimplementedError('docStoreProvider harus di-override di main()'),
);
