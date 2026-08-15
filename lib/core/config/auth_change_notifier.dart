import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthChangeNotifier extends ChangeNotifier {
  final Ref ref;

  AuthChangeNotifier(this.ref) {
    ref.listen(authStateProvider, (previous, next) {
      notifyListeners();
    });
  }
}
