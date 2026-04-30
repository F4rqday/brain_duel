import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class GameScreen extends StatefulWidget {
  final String gameId;
  const GameScreen({super.key, required this.gameId});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int _currentQuestion = 0;
  int _myScore = 0;
  int _opponentScore = 0;
  int _timeLeft = 10;
  int? _selectedAnswer;
  Timer? _timer;

  final List<Map<String, dynamic>> _questions = [
    {
      'text': 'Какая столица Австралии?',
      'options': ['Сидней', 'Канберра', 'Мельбурн', 'Брисбен'],
      'correct': 1,
    },
    {
      'text': 'Сколько континентов на Земле?',
      'options': ['5', '6', '7', '8'],
      'correct': 2,
    },
    {
      'text': 'Самая длинная река в мире?',
      'options': ['Амазонка', 'Нил', 'Янцзы', 'Миссисипи'],
      'correct': 1,
    },
    {
      'text': 'Кто написал "Войну и мир"?',
      'options': ['Достоевский', 'Чехов', 'Толстой', 'Пушкин'],
      'correct': 2,
    },
    {
      'text': 'Сколько игроков в футбольной команде?',
      'options': ['9', '10', '11', '12'],
      'correct': 2,
    },
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() {
      _timeLeft = 10;
      _selectedAnswer = null;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _timeLeft--);
      if (_timeLeft <= 0) {
        timer.cancel();
        _nextQuestion();
      }
    });
  }

  void _selectAnswer(int index) {
    if (_selectedAnswer != null) return;
    _timer?.cancel();
    setState(() => _selectedAnswer = index);

    final correct = _questions[_currentQuestion]['correct'];
    if (index == correct) {
      setState(() => _myScore += 100 + (_timeLeft * 5));
    }
    setState(() => _opponentScore += 80);

    Future.delayed(const Duration(seconds: 1), _nextQuestion);
  }

  void _nextQuestion() {
    if (_currentQuestion >= _questions.length - 1) {
      context.go('/result/${widget.gameId}');
      return;
    }
    setState(() => _currentQuestion++);
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_currentQuestion];

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  _PlayerScore('Ты', _myScore, AppTheme.primary),
                  const Spacer(),
                  Text(
                    '${_currentQuestion + 1}/${_questions.length}',
                    style: const TextStyle(color: AppTheme.textSecondary),
                  ),
                  const Spacer(),
                  _PlayerScore('Соперник', _opponentScore, AppTheme.secondary),
                ],
              ),
              const SizedBox(height: 24),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: _timeLeft / 10,
                  minHeight: 8,
                  backgroundColor: AppTheme.surface,
                  valueColor: AlwaysStoppedAnimation(
                    _timeLeft > 5 ? AppTheme.correct : AppTheme.wrong,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$_timeLeft сек',
                style: const TextStyle(color: AppTheme.textSecondary),
              ),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  q['text'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ...List.generate(4, (i) {
                Color color = AppTheme.surface;
                if (_selectedAnswer != null) {
                  if (i == q['correct']) {
                    color = AppTheme.correct.withOpacity(0.3);
                  } else if (i == _selectedAnswer) {
                    color = AppTheme.wrong.withOpacity(0.3);
                  }
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    onTap: () => _selectAnswer(i),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _selectedAnswer == i
                              ? AppTheme.primary
                              : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        q['options'][i],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlayerScore extends StatelessWidget {
  final String name;
  final int score;
  final Color color;
  const _PlayerScore(this.name, this.score, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(name,
            style:
                const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
        Text(
          '$score',
          style: TextStyle(
            color: color,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
