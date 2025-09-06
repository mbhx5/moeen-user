
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:moeen_user/app/locator.iconfig.dart';

final locator = GetIt.instance;
@injectableInit
Future<void> configure() => $initGetIt(locator);
