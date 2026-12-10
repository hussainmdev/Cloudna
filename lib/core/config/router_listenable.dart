import 'package:cloudna/core/auth/providers/auth_state_provider.dart';
import 'package:cloudna/core/space/providers/space_state_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RouterListenable extends ChangeNotifier {
  final Ref ref;

  RouterListenable(this.ref) {
    ref.listen(authStateProvider, (_, _) {
      notifyListeners();
    });
    ref.listen(spaceStateProvider, (_, _) {
      notifyListeners();
    });
  }
}
