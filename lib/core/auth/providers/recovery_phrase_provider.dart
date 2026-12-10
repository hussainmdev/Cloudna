import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'recovery_phrase_provider.g.dart';

@Riverpod(keepAlive: true)
class RecoveryPhrase extends _$RecoveryPhrase {
  @override
  List<String> build() {
    return [];
  }

  void setRecoveryPhrase(String phrase) {
    state = phrase.split(' ');
  }
}
