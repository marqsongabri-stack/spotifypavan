import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {

  static Future<void> saveMusic(
    String title,
    String artist,
    String image,
  ) async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('title', title);
    await prefs.setString('artist', artist);
    await prefs.setString('image', image);
  }
}
