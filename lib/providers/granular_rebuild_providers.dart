import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Two independent pieces of state. Only widgets watching the changed one rebuild.
final firstNameProvider = StateProvider<String>((ref) => 'Jane');
final lastNameProvider = StateProvider<String>((ref) => 'Doe');
