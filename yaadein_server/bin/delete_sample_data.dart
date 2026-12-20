import 'package:yaadein_server/src/generated/serverpod.dart';
import 'package:yaadein_server/src/seed/campus_sample_seed.dart';

/// One-step admin script to remove all sample demo memories (`isSample == true`).
/// Run from `yaadein_server/` with:
/// `dart run bin/delete_sample_data.dart`
Future<void> main(List<String> args) async {
  final pod = Serverpod(args);
  await pod.start();
  try {
    final deletedCount = await pod.withSession(deleteAllSampleMemories);
    print('Deleted $deletedCount sample memories.');
  } finally {
    await pod.shutdown(exitProcess: true);
  }
}
