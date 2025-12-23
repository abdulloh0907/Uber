import 'package:get_storage/get_storage.dart';

class StorageService {
  static Future<void> writeData({
    required String key,
    required dynamic value,
  }) async {
    try {
      await GetStorage().write(key, value);
    } catch (e) {
      print('Saqlashda xatolik: $e');
    }
  }

  static dynamic readData({required String key}) {
    return GetStorage().read(key);
  }

  static Future<void> removeData({required String key}) async {
    try {
      await GetStorage().remove(key);
    } catch (e) {
      print('Ochirishda xatolik: $e');
    }
  }
}
