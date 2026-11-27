import 'dart:io';

import 'package:path_provider/path_provider.dart';

String? _pending;
bool _writing = false;

/// One bounded latest report in the app sandbox; never sent over the network.
/// Coalescing avoids an unbounded write queue. Copy the report before a new run.
Future<void> writeTiming(String json) async {
  _pending = json;
  if (_writing) return;
  _writing = true;
  try {
    final support = await getApplicationSupportDirectory();
    final directory = Directory('${support.path}/notification-timing');
    await directory.create(recursive: true);
    while (_pending != null) {
      final value = _pending!;
      _pending = null;
      final temporary = File('${directory.path}/latest.json.tmp');
      await temporary.writeAsString(value, flush: false);
      await temporary.rename('${directory.path}/latest.json');
    }
  } catch (_) {
    _pending = null;
  } finally {
    _writing = false;
  }
}
