import 'package:get_it/get_it.dart';
import 'package:palindromo_app/presentation/cubit/palindrome_cubit.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerFactory(() => PalindromeCubit());
}
