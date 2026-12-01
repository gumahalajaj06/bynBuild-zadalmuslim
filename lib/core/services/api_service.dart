import 'package:dio/dio.dart';
import '../constants/api_config.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));

  Future<Response> getQuranData() async {
    return await _dio.get(ApiConfig.quranJsonRepo);
  }

  Future<Response> getAdhkarData() async {
    return await _dio.get(ApiConfig.adhkarRepo);
  }

  Future<Response> getTafsir(int surah, int ayah, String tafsirId) async {
    return await _dio.get('${ApiConfig.tafsirApi}$tafsirId/$surah/$ayah.json');
  }

  Future<Response> getReciters() async {
    return await _dio.get('${ApiConfig.mp3QuranApi}/reciters?language=ar');
  }
}
