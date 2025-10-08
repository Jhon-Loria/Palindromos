part of 'palindrome_cubit.dart';

class PalindromeState extends Equatable {
  final String word;
  final bool? isPalindrome;

  const PalindromeState({this.word = '', this.isPalindrome});

  @override
  List<Object?> get props => [word, isPalindrome];
}
