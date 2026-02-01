import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import '../models/category.dart';
import '../models/question.dart';
import '../services/question_generator.dart';
import '../services/storage_service.dart';
import 'dart:async';

class GameScreen extends StatefulWidget {
  final GameCategory category;
  final int level;

  const GameScreen({super.key, required this.category, required this.level});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late Question _currentQuestion;
  int _score = 0;
  int _questionNumber = 1;
  int _correctAnswers = 0;
  final int _totalQuestions = 10;
  bool _answered = false;
  int? _selectedAnswer;
  Timer? _timer;
  int _timeLeft = 30;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _generateNewQuestion();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _confettiController.dispose();
    super.dispose();
  }

  void _generateNewQuestion() {
    setState(() {
      _currentQuestion = QuestionGenerator.generateQuestion(
        widget.category.id,
        widget.level,
      );
      _answered = false;
      _selectedAnswer = null;
      _timeLeft = 30;
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0 && !_answered) {
        setState(() {
          _timeLeft--;
        });
      } else if (_timeLeft == 0 && !_answered) {
        _answerQuestion(null); // Tiempo agotado
      }
    });
  }

  void _answerQuestion(int? answerIndex) {
    if (_answered) return;

    setState(() {
      _answered = true;
      _selectedAnswer = answerIndex;
    });

    final isCorrect = answerIndex == _currentQuestion.correctAnswerIndex;
    
    if (isCorrect) {
      _correctAnswers++;
      final points = _calculatePoints();
      _score += points;
      StorageService.updateScore(points, true);
      _confettiController.play();
    } else {
      StorageService.updateScore(0, false);
    }

    // Esperar 2 segundos antes de la siguiente pregunta
    Future.delayed(const Duration(seconds: 2), () {
      if (_questionNumber < _totalQuestions) {
        setState(() {
          _questionNumber++;
        });
        _generateNewQuestion();
        _startTimer();
      } else {
        _finishGame();
      }
    });
  }

  int _calculatePoints() {
    // Más puntos por respuestas rápidas y niveles altos
    final basePoints = 10 * widget.level;
    final timeBonus = (_timeLeft / 30 * 10).round();
    return basePoints + timeBonus;
  }

  Future<void> _finishGame() async {
    _timer?.cancel();
    
    // Actualizar progreso de categoría
    if (_correctAnswers >= 7) { // 70% para avanzar
      await StorageService.updateCategoryProgress(
        widget.category.id,
        widget.level + 1,
        _score,
      );
    }

    if (!mounted) return;

    // Easter egg si completó el nivel máximo (50)
    final bool isMaxLevel = widget.level == 50 && _correctAnswers >= 7;

    // Mostrar diálogo de resultados
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _buildResultDialog(isMaxLevel: isMaxLevel),
    );
  }

  Widget _buildResultDialog({bool isMaxLevel = false}) {
    final accuracy = (_correctAnswers / _totalQuestions * 100).round();
    final passed = _correctAnswers >= 7;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: passed
                ? [Colors.green.shade400, Colors.teal.shade400]
                : [Colors.orange.shade400, Colors.red.shade400],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              passed ? '¡Excelente! 🎉' : '¡Sigue Intentando! 💪',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  _buildResultRow('Puntuación', '$_score'),
                  const Divider(color: Colors.white54, height: 20),
                  _buildResultRow('Correctas', '$_correctAnswers/$_totalQuestions'),
                  const Divider(color: Colors.white54, height: 20),
                  _buildResultRow('Precisión', '$accuracy%'),
                ],
              ),
            ),
            if (passed) ...[
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  isMaxLevel ? '👑 ¡Categoría Completada!' : '🔓 Nivel Desbloqueado!',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
            if (isMaxLevel) ...[
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                ),
                child: Column(
                  children: [
                    const Text(
                      '🎮',
                      style: TextStyle(fontSize: 30),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Desarrollado por',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'ENFIS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.3),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Salir'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      setState(() {
                        _score = 0;
                        _questionNumber = 1;
                        _correctAnswers = 0;
                      });
                      _generateNewQuestion();
                      _startTimer();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Color(widget.category.color),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Reintentar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(widget.category.color),
                  Color(widget.category.color).withOpacity(0.7),
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(
                    child: _buildQuestionArea(),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              particleDrag: 0.05,
              emissionFrequency: 0.05,
              numberOfParticles: 50,
              gravity: 0.1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 28),
                onPressed: () => Navigator.pop(context),
              ),
              Column(
                children: [
                  Text(
                    'Nivel ${widget.level}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Pregunta $_questionNumber/$_totalQuestions',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  '⭐ $_score',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          // Barra de progreso y temporizador
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: _questionNumber / _totalQuestions,
                  backgroundColor: Colors.white.withOpacity(0.2),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  minHeight: 8,
                ),
              ),
              const SizedBox(width: 15),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _timeLeft <= 10 ? Colors.red : Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '⏱️ $_timeLeft',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate()
      .fadeIn(duration: 400.ms);
  }

  Widget _buildQuestionArea() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Pregunta
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Text(
              _currentQuestion.question,
              style: TextStyle(
                color: Color(widget.category.color),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ).animate(key: ValueKey(_questionNumber))
            .fadeIn(duration: 400.ms)
            .slideX(begin: 0.2, end: 0),
          
          const SizedBox(height: 30),
          
          // Opciones
          Expanded(
            child: ListView.builder(
              itemCount: _currentQuestion.options.length,
              itemBuilder: (context, index) {
                return _buildOptionButton(index);
              },
            ),
          ),
          
          // Explicación (solo si ya respondió)
          if (_answered)
            Container(
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Text('💡', style: TextStyle(fontSize: 24)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _currentQuestion.explanation,
                      style: TextStyle(
                        color: Color(widget.category.color),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate()
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.3, end: 0),
        ],
      ),
    );
  }

  Widget _buildOptionButton(int index) {
    final isSelected = _selectedAnswer == index;
    final isCorrect = index == _currentQuestion.correctAnswerIndex;
    
    Color backgroundColor;
    if (!_answered) {
      backgroundColor = Colors.white;
    } else if (isCorrect) {
      backgroundColor = Colors.green;
    } else if (isSelected && !isCorrect) {
      backgroundColor = Colors.red;
    } else {
      backgroundColor = Colors.white.withOpacity(0.5);
    }

    return GestureDetector(
      onTap: _answered ? null : () => _answerQuestion(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: _answered && isCorrect ? Colors.green : Colors.transparent,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _answered
                    ? (isCorrect ? Colors.green.shade700 : (isSelected ? Colors.red.shade700 : Color(widget.category.color).withOpacity(0.3)))
                    : Color(widget.category.color).withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  String.fromCharCode(65 + index), // A, B, C, D
                  style: TextStyle(
                    color: _answered && (isCorrect || isSelected) ? Colors.white : Color(widget.category.color),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                _currentQuestion.options[index],
                style: TextStyle(
                  color: _answered ? Colors.white : Color(widget.category.color),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (_answered && isCorrect)
              const Icon(Icons.check_circle, color: Colors.white, size: 28),
            if (_answered && isSelected && !isCorrect)
              const Icon(Icons.cancel, color: Colors.white, size: 28),
          ],
        ),
      ),
    ).animate(key: ValueKey('${_questionNumber}_$index'))
      .fadeIn(duration: 300.ms, delay: (index * 100).ms)
      .slideX(begin: 0.3, end: 0);
  }
}
