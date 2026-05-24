import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../sync/tip_store.dart';

final tipStoreProvider = Provider<TipStore>((ref) => TipStore());
