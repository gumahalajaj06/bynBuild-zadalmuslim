import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/services/api_service.dart';
import '../shared/models/quran_model.dart';
import '../shared/models/adhkar_model.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final quranDataProvider = FutureProvider<List<SurahModel>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  final response = await api.getQuranData();
  final List data = response.data['data']['surahs'] ?? [];
  return data.map((s) => SurahModel.fromJson(s)).toList();
});

final adhkarDataProvider = FutureProvider<List<AdhkarCategory>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  final response = await api.getAdhkarData();
  final Map<String, dynamic> data = response.data;
  return data.entries.map((e) => AdhkarCategory.fromJson({
    'category': e.key,
    'array': e.value,
  })).toList();
});
