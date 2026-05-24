// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PlayerStore on _PlayerStore, Store {
  late final _$currentMusicAtom =
      Atom(name: '_PlayerStore.currentMusic', context: context);

  @override
  MusicModel? get currentMusic {
    _$currentMusicAtom.reportRead();
    return super.currentMusic;
  }

  @override
  set currentMusic(MusicModel? value) {
    _$currentMusicAtom.reportWrite(value, super.currentMusic, () {
      super.currentMusic = value;
    });
  }

  late final _$isPlayingAtom =
      Atom(name: '_PlayerStore.isPlaying', context: context);

  @override
  bool get isPlaying {
    _$isPlayingAtom.reportRead();
    return super.isPlaying;
  }

  @override
  set isPlaying(bool value) {
    _$isPlayingAtom.reportWrite(value, super.isPlaying, () {
      super.isPlaying = value;
    });
  }

  late final _$playMusicAsyncAction =
      AsyncAction('_PlayerStore.playMusic', context: context);

  @override
  Future<void> playMusic(MusicModel music) {
    return _$playMusicAsyncAction.run(() => super.playMusic(music));
  }

  late final _$_PlayerStoreActionController =
      ActionController(name: '_PlayerStore', context: context);

  @override
  void togglePlay() {
    final _$actionInfo = _$_PlayerStoreActionController.startAction(
        name: '_PlayerStore.togglePlay');
    try {
      return super.togglePlay();
    } finally {
      _$_PlayerStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
currentMusic: ${currentMusic},
isPlaying: ${isPlaying}
    ''';
  }
}
