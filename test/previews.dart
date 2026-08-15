import 'package:flutter/material.dart';

import 'package:flutter/widget_previews.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cloudna/core/auth/screens/login_screen.dart';

@Preview()
Widget loginScreenPreview() {
  return ProviderScope(
    child: const MaterialApp(
      home: LoginScreen()
    ),
  );
}