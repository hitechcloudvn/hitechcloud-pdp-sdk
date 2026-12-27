// Example: credentials come from HITECHCLOUD_PDP_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_pdp/hitechcloud_pdp.dart';

Future<void> main() async {
  final client = Pdp();
  try {
    print('Client ready: ${client.transport.baseUrl}');
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
