// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_bytes_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(fileBytes)
final fileBytesProvider = FileBytesFamily._();

final class FileBytesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List?>,
          Uint8List?,
          FutureOr<Uint8List?>
        >
    with $FutureModifier<Uint8List?>, $FutureProvider<Uint8List?> {
  FileBytesProvider._({
    required FileBytesFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'fileBytesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fileBytesHash();

  @override
  String toString() {
    return r'fileBytesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List?> create(Ref ref) {
    final argument = this.argument as String?;
    return fileBytes(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FileBytesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fileBytesHash() => r'c4259d19308ba9ab63c414a20ec6082801260dc2';

final class FileBytesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List?>, String?> {
  FileBytesFamily._()
    : super(
        retry: null,
        name: r'fileBytesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FileBytesProvider call(String? id) =>
      FileBytesProvider._(argument: id, from: this);

  @override
  String toString() => r'fileBytesProvider';
}
