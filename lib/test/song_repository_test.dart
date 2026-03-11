import 'package:week8/data/repositories/songs/song_repository.dart';
import 'package:week8/data/repositories/songs/song_repository_mock.dart';

void main() async {
  //   Instantiate the  song_repository_mock

  // Test both the success and the failure of the post request

  SongRepository song = SongRepositoryMock();

  song
      .fetchSongById('2')
      .then((song) {
        print(song!.title);
      })
      .catchError((e) {
        print(e);
      });


  try{
    final theSongifound = await song.fetchSongById('10');
    print(theSongifound!.title);
  }catch(e){
    print(e);
  }
  // Handle the Future using 2 ways  (2 tests)
  // - Using then() with .catchError().
  // - Using async/await with try/catch.
}
