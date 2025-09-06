import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:moeen_user/app/locator.dart';
import 'package:moeen_user/utils/color_utils.dart';
import 'package:moeen_user/utils/size_config.dart';
import 'package:moeen_user/view_models/local_provider.dart';
import 'package:moeen_user/view_models/main_view_model.dart';
import 'package:moeen_user/views/auth_management/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:moeen_user/generated/gen_l10n/app_localizations.dart';
import 'l10n/l10n.dart';

class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isAndroid) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
          apiKey: 'AIzaSyD6Taepori4lg9EMp4t3bTBrAcKVTwzsvg',
          appId: '1:295518161411:android:212db4443411d1f6e21c36',
          messagingSenderId: '295518161411',
          projectId: 'moeen-ea4c0',
          storageBucket: 'moeen-ea4c0.firebasestorage.app',
        )
    );
  }
  else if (Platform.isIOS) {
    await Firebase.initializeApp();
  }

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  await dotenv.load(fileName: ".env");
  await configure();
  HttpOverrides.global = MyHttpOverrides();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  SharedPreferences? prefs;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
      viewModelBuilder: () => locator<MainViewModel>(),
      builder: (context, model, child) {
        return GestureDetector(
          onTap: () {
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          child: ChangeNotifierProvider(
            create: (context) {
              return LocaleProvider()
                ..locale = L10n.all[prefs?.getInt("language") ?? 0];
            },
            builder: ((context, child) {
              return child!;
            }),
            child: Consumer<LocaleProvider>(builder: (context, model, child) {
              return MaterialApp(
                title: '',
                debugShowCheckedModeBanner: false,
                navigatorKey: StackedService.navigatorKey,
                shortcuts: {
                  LogicalKeySet(LogicalKeyboardKey.space):
                  const ActivateIntent(),
                },
                supportedLocales: L10n.all,
                locale: model.locale,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  // GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                theme: ThemeData(
                    primaryColor: ColorUtils.black,
                    datePickerTheme: const DatePickerThemeData(
                      backgroundColor: ColorUtils.white,
                      yearStyle: TextStyle(color: Colors.black),
                    ),
                    dropdownMenuTheme: const DropdownMenuThemeData(
                        textStyle: TextStyle(color: Colors.black))),
                builder: (context, child) {
                  return MediaQuery(
                    data: MediaQuery.of(context)
                        .copyWith(textScaleFactor: 1.0, devicePixelRatio: 1.0),
                    child: Overlay(
                      initialEntries: [
                        OverlayEntry(
                          builder: (context) {
                            return child!;
                          },
                        ),
                      ],
                    ),
                  );
                },
                home: LayoutBuilder(
                  builder: (context, constraints) {
                    return OrientationBuilder(
                      builder: (context, orientation) {
                        SizeConfig().init(constraints, orientation);
                        return SplashScreen();
                      },
                    );
                  },
                ),
              );
            }),
          ),
        );
      },
      onViewModelReady: (model) async {
        prefs = await SharedPreferences.getInstance();
      },
      fireOnViewModelReadyOnce: true,
      disposeViewModel: false,
    );
  }
}
