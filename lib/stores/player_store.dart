import 'package:mobx/mobx.dart';
import '../models/music_model.dart';
import '../services/shared_preferences_service.dart';

part 'player_store.g.dart';

class PlayerStore = _PlayerStore with _$PlayerStore;

abstract class _PlayerStore with Store {

  @observable
  MusicModel? currentMusic;

  @observable
  bool isPlaying = false;

  @action
  Future<void> playMusic(MusicModel music) async {
    currentMusic = music;
    isPlaying = true;

    await SharedPreferencesService.saveMusic(
      music.title,
      music.artist,
      music.image,
    );
  }

  @action
  void togglePlay() {
    isPlaying = !isPlaying;
  }
}
