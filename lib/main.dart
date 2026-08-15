import 'package:cloudna/core/config/router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


void main(){
  final container = ProviderContainer();
  final router = container.read(routerProvider);
  runApp(ProviderScope(
    child: MaterialApp.router(
      routerConfig: router,
    ),
  ));
}