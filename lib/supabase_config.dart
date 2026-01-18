import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static Future<void> init() async {
    await Supabase.initialize(
      url: 'https://gizzxukavuhwpbfvffav.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imdpenp4dWthdnVod3BiZnZmZmF2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njg0ODIxNTgsImV4cCI6MjA4NDA1ODE1OH0.YvmSL-O49kN8cdAd-f4MBjZDMLNb-oF5serED20DkHQ',
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
