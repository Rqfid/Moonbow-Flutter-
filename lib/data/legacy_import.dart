import 'dart:convert';

import 'doc_store.dart';

/// Memindahkan data dari Moonbow web (localStorage) ke penyimpanan Flutter.
///
/// [exported] berbentuk JSON `{"kunci": "nilai persis seperti di localStorage"}`.
/// Nilai yang berisi JSON valid disimpan sebagai JSON, sisanya sebagai teks.
/// Semua kunci diimpor apa adanya supaya tidak ada data yang hilang.
/// Mengembalikan jumlah kunci yang diimpor.
int importLegacyLocalStorage(DocStore store, String exported) {
  final decoded = jsonDecode(exported);
  if (decoded is! Map<String, dynamic>) {
    throw const FormatException('Format ekspor tidak dikenali: harus berupa objek JSON.');
  }

  var count = 0;
  decoded.forEach((key, raw) {
    Object? value = raw;
    if (raw is String) {
      try {
        value = jsonDecode(raw);
      } on FormatException {
        value = raw;
      }
    }
    store.write(key, value);
    count++;
  });
  return count;
}
