
import 'package:get_it/get_it.dart';
import '../services/dio_service.dart';
import '../services/prefrence_viewModel.dart';
import '../view_models/main_view_model.dart';
import 'locator.dart';

Future<void> $initGetIt(GetIt g, {String? environment}) async {
  PrefrencesViewModel prefrencesViewModel = PrefrencesViewModel();
  await prefrencesViewModel.getUserData();
  await prefrencesViewModel.setLocalLanguage();

  g.registerLazySingleton<PrefrencesViewModel>(() => prefrencesViewModel);
  //Services
  g.registerLazySingleton<DioService>(() => DioService());
  MainViewModel mainViewModel = MainViewModel();
  mainViewModel.dioService = locator<DioService>();
  g.registerLazySingleton<MainViewModel>(() => mainViewModel);
}
