import 'package:fintech_encryption_poc/logic/bloc/payment_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/screens/login_screen.dart';

void main() {
  runApp(const FintechApp());
}

class FintechApp extends StatelessWidget {
  const FintechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PaymentBloc>(
          create: (context) => PaymentBloc(),
        ),
      ],
      child: MaterialApp(
        title: 'FinSecure Banking',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: const Color(0xFFF4F6F9),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1E3C72),
            primary: const Color(0xFF1E3C72),
            secondary: const Color(0xFF2A5298),
          ),
        ),
        home: const LoginScreen(),
      ),
    );
  }
}