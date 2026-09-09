import 'package:supabase_flutter/supabase_flutter.dart';

enum AppPostgresChangeEvent {
  insert,
  update,
  delete,
  all;

  factory AppPostgresChangeEvent.fromSupabaseChangeEvent(
    PostgresChangeEvent event,
  ) {
    return switch (event) {
      PostgresChangeEvent.insert => AppPostgresChangeEvent.insert,
      PostgresChangeEvent.update => AppPostgresChangeEvent.update,
      PostgresChangeEvent.delete => AppPostgresChangeEvent.delete,
      PostgresChangeEvent.all => AppPostgresChangeEvent.all,
    };
  }
}
