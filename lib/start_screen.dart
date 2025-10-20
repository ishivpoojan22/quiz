import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final Function() startQuiz;
  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Opacity(
        //   opacity: 0.5,
        //   child: Image.asset('assets/image/quiz-logo.png', width: 300),
        // ),
        Image.asset(
          'assets/image/quiz-logo.png',
          width: 300,
          color: const Color.fromARGB(150, 255, 255, 255),
        ),
        SizedBox(height: 80),
        Text(
          'Learn Flutter in Quiz Way',

          style: GoogleFonts.lato(
            color: const Color.fromARGB(255, 214, 183, 240),
            fontSize: 24,
          ),
        ),
        SizedBox(height: 30),
        OutlinedButton.icon(
          onPressed: () {
            startQuiz();
          },
          icon: Icon(Icons.arrow_right_alt_sharp),
          style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
          label: Text('Start Quiz'),
        ),
      ],
    );
  }
}
