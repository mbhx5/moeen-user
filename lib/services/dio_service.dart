import 'package:dio/dio.dart';
import 'package:moeen_user/services/prefrence_viewModel.dart';

import '../app/locator.dart';
import '../utils/api_url.dart';

class DioService {
  Dio dio = Dio();
  PrefrencesViewModel prefViewModel = locator<PrefrencesViewModel>();

  DioService.withPrefModel(PrefrencesViewModel prefViewModel) {
    this.prefViewModel = prefViewModel;
    setUpDio();
  }

  DioService() {
    setUpDio();
  }

  void setUpDio() {
    updateOptions();
    dio.interceptors.add(InterceptorsWrapper(
      onError: (e, handler) {
        if (e.type == DioExceptionType.badResponse) {}
        handler.next(e);
      },
      onRequest: (options, handler) {
        handler.next(options);
      },
      onResponse: (e, handler) {
        handler.next(e);
      },
    ));
  }

  updateOptions() {
    dio.options = BaseOptions(baseUrl: ApiUrls.base_url, headers: {
      if (prefViewModel.myAuth != null)
        "Authorization":
            "Bearer ${prefViewModel.myAuth!.data?.userinfo?.apiToken ?? ""}",
    });
  }
}
