import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// StateProvider untuk search query
final searchProvider = StateProvider<String>((ref) => '');
