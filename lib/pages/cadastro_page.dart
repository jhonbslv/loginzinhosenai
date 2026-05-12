import 'package:flutter/material.dart';

class CadastroPage extends StatelessWidget {
  const CadastroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 200,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF0D0D),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(4),
                    bottomRight: Radius.circular(4),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/senai.png',
                      width: 150,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Cadastre-se',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _Label(text: 'Nome:'),
                    const SizedBox(height: 8),
                    const _InputField(
                      hint: 'Insira seu nome:',
                    ),

                    const SizedBox(height: 20),

                    const _Label(text: 'Sobrenome:'),
                    const SizedBox(height: 8),
                    const _InputField(
                      hint: 'Insira seu sobrenome:',
                    ),

                    const SizedBox(height: 20),

                    const _Label(text: 'E-mail:'),
                    const SizedBox(height: 8),
                    const _InputField(
                      hint: 'Insira seu email:',
                    ),

                    const SizedBox(height: 20),

                    const _Label(text: 'Telefone:'),
                    const SizedBox(height: 8),
                    const _InputField(
                      hint: 'Insira seu telefone:',
                    ),

                    const SizedBox(height: 20),

                    const _Label(text: 'Senha:'),
                    const SizedBox(height: 8),
                    const _InputField(
                      hint: 'Insira sua senha:',
                      obscureText: true,
                    ),

                    const SizedBox(height: 20),

                    const _Label(text: 'Confirmar senha:'),
                    const SizedBox(height: 8),
                    const _InputField(
                      hint: 'Insira sua senha:',
                      obscureText: true,
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      width: double.infinity,
                      height: 42,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: const Text(
                          'Cadastre-se',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;

  const _Label({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        color: Colors.black,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final String hint;
  final bool obscureText;

  const _InputField({
    required this.hint,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: TextField(
        obscureText: obscureText,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 14,
          ),
          filled: true,
          fillColor: const Color(0xFFEAEAEA),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}