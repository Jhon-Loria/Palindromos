import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'palindrome_state.dart';

class PalindromeCubit extends Cubit<PalindromeState> {
  PalindromeCubit() : super(const PalindromeState());

  void checkPalindrome(String word) {
    if (word.isEmpty) {
      emit(const PalindromeState()); // Reset to initial state
      return;
    }

    // Sanitize the word: remove spaces and convert to lowercase for a fair comparison.
    final sanitizedWord = word.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

    if (sanitizedWord.isEmpty) {
        emit(PalindromeState(word: word, isPalindrome: null));
        return;
    }

    final reversedWord = sanitizedWord.split('').reversed.join('');
    final bool isPalindromeResult = sanitizedWord == reversedWord;

    emit(PalindromeState(word: word, isPalindrome: isPalindromeResult));
  }
}