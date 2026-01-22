import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:localit/Fetusers/spalash/presentation/view/splash_view.dart';
import 'package:localit/l10n/app_localizations.dart';
import 'package:localit/l10n/cubit/Trance/locale_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final localeCubit = LocaleCubit();
  await localeCubit.loadSavedLocale(); // تحميل اللغة المحفوظة

  runApp(MyApp(localeCubit: localeCubit));
}

class MyApp extends StatelessWidget {
  final LocaleCubit localeCubit;

  const MyApp({super.key, required this.localeCubit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: localeCubit,
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: locale,
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const SplashView(),
          );
        },
      ),
    );
  }
}
