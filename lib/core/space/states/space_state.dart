import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';


part 'space_state.freezed.dart';

@freezed
abstract class SpaceState with _$SpaceState {
  const factory SpaceState({
    required Uint8List spaceKey,
    required String spaceId,
  }) = _SpaceState;
}
