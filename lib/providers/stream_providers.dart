import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// 7. STREAM PROVIDER — Real-time data (Firebase, WebSocket, Streams)
// Use for: live updates, timers, connection status. Rebuilds on each event.
// Advantage: same AsyncValue loading/error/data; no manual StreamSubscription.
// ---------------------------------------------------------------------------

/// Stream of current seconds (refreshes every second). Simulates real-time data.
final timeStreamProvider = StreamProvider<int>((ref) {
  return Stream.periodic(const Duration(seconds: 1), (i) => i);
});

/// Stream of strings (simulated chat or log). autoDispose stops when not listened.
final messagesStreamProvider = StreamProvider.autoDispose<List<String>>((ref) {
  final controller = StreamController<List<String>>();
  var count = 0;
  final timer = Timer.periodic(const Duration(seconds: 2), (_) {
    count++;
    controller.add(List.generate(count.clamp(1, 10), (i) => 'Message ${i + 1}'));
  });
  ref.onDispose(() {
    timer.cancel();
    controller.close();
  });
  return controller.stream;
});
