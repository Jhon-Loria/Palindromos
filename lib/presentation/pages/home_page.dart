import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palindromo_app/presentation/cubit/palindrome_cubit.dart';
import 'package:palindromo_app/presentation/widgets/input_field.dart';
import 'package:palindromo_app/presentation/widgets/result_display.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verificador de Palíndromos'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            // Campo de entrada
            InputField(controller: _controller),
            const SizedBox(height: 20),
            // Botón de verificación
            Builder(
              builder: (context) {
                return ElevatedButton(
                  onPressed: () {
                    final text = _controller.text;
                    if (text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Por favor escribe una palabra'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else {
                      context.read<PalindromeCubit>().checkPalindrome(text);
                    }
                    // Hide keyboard
                    FocusScope.of(context).unfocus();
                  },
                  child: const Text('Verificar'),
                );
              }
            ),
            const SizedBox(height: 40),
            // Resultado
            const ResultDisplay(),
          ],
        ),
      ),
    );
  }
}