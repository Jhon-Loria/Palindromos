import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palindromo_app/core/theme/theme_config.dart';
import 'package:palindromo_app/presentation/cubit/palindrome_cubit.dart';
import 'package:palindromo_app/presentation/pages/home_page.dart';
import 'package:palindromo_app/service_locator.dart';

void main() {
  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PalindromeCubit>(),
      child: MaterialApp(
        title: 'Palindromo App',
        theme: ThemeConfig.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const HomePage(),
      ),
    );
  }
}
