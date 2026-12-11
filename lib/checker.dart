import 'dart:async';

import 'package:face_recognition_sdk/face_recognition_sdk.dart';

/// Owns the engine and publishes status messages on a broadcast stream.
class Checker {
  Checker({required this.useCase});

  final String useCase;
  final _messages = StreamController<String>.broadcast();

  // Keep the license key out of source control.
  static const _license = 'YOUR_LICENSE_KEY';

  Stream<String> get statuses => _messages.stream;

  Future<void> activate() async {
    _messages.add('Activating...');
    final state = await FaceEngine.instance.start(_license);
    _messages.add(state == EngineState.ready
        ? 'Ready'
        : 'Activation failed: ${FaceEngine.instance.stateMessage}');
  }

  Future<void> run(String probePath) async {
    _messages.add('[$useCase] Checking...');
    final gallery = await FaceGallery.open();
    final outcome = await gallery.identify(probePath, FaceLimits.standard, livenessOn: true);
    _messages.add(_describe(outcome));
  }

  String _describe(IdentifyOutcome outcome) {
    if (outcome is IdentifyRejected) return 'Rejected: ${outcome.reason}';
    if (outcome is IdentifyDone) {
      final best = outcome.result.primary?.best;
      return best == null ? 'No match.' : '${best.name} (${best.similarity.toStringAsFixed(2)})';
    }
    return 'Unexpected result.';
  }

  void dispose() => _messages.close();
}
