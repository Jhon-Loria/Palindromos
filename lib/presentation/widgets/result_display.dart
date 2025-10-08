import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palindromo_app/presentation/cubit/palindrome_cubit.dart';

class ResultDisplay extends StatelessWidget {
  const ResultDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PalindromeCubit, PalindromeState>(
      builder: (context, state) {
        if (state.isPalindrome == null || state.word.isEmpty) {
          return const SizedBox.shrink(); // Empty space
        }
        
        final isPalindrome = state.isPalindrome!;
        final word = state.word;
        
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '"$word"',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                isPalindrome ? 'Es palíndromo ✅' : 'No es palíndromo ❌',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: isPalindrome 
                      ? const Color(0xFF2D5016) 
                      : Colors.red.shade600,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}