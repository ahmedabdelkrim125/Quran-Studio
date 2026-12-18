import 'package:get_it/get_it.dart';
import 'package:quran_clear/feat/enhancement/data/repo/enhancement_repo.dart';
import 'package:quran_clear/feat/enhancement/data/repo/enhancement_repo_impl.dart';
import 'package:quran_clear/feat/enhancement/logic/enhancement_cubit.dart';
import 'package:quran_clear/feat/library/data/models/audio_item.dart';
import 'package:quran_clear/feat/library/data/repo/library_repo.dart';
import 'package:quran_clear/feat/library/data/repo/library_repo_impl.dart';
import 'package:quran_clear/feat/library/logic/library_cubit.dart';
import 'package:quran_clear/feat/recording/data/repo/recording_repo.dart';
import 'package:quran_clear/feat/recording/data/repo/recording_repo_impl.dart';
import 'package:quran_clear/feat/recording/logic/recording_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);

  getIt.registerLazySingleton<LibraryRepo>(
    () => LibraryRepoImpl(getIt<SharedPreferences>()),
  );
  getIt.registerLazySingleton<RecordingRepo>(RecordingRepoImpl.new);
  getIt.registerLazySingleton<EnhancementRepo>(EnhancementRepoImpl.new);

  getIt.registerFactory<LibraryCubit>(
    () => LibraryCubit(getIt<LibraryRepo>()),
  );
  getIt.registerFactory<RecordingCubit>(
    () => RecordingCubit(getIt<RecordingRepo>(), getIt<LibraryRepo>()),
  );
  getIt.registerFactoryParam<EnhancementCubit, AudioItem, void>(
    (item, _) => EnhancementCubit(
      item,
      getIt<EnhancementRepo>(),
      getIt<LibraryRepo>(),
    ),
  );
}
