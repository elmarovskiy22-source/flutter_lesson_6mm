import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

part 'combined_login_notes.gr.dart';

void main() {
  runApp(const LoginAndNotesApp());
}

class LoginAndNotesApp extends StatelessWidget {
  const LoginAndNotesApp({super.key});

  static final _router = CombinedAppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Заметки',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF8A00)),
        scaffoldBackgroundColor: const Color(0xFFF8F9FB),
      ),
      routerConfig: _router.config(),
    );
  }
}

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class CombinedAppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: LoginRoute.page, initial: true),
    AutoRoute(page: NotesRoute.page),
    AutoRoute(page: NoteDetailRoute.page),
  ];
}

class Note {
  const Note({required this.title, required this.text, required this.date});

  final String title;
  final String text;
  final DateTime date;
}

final _notes = <Note>[
  Note(
    title: 'Идеи для проекта',
    text:
        'Продумать основные экраны приложения, собрать обратную связь и составить список задач на первую неделю.',
    date: DateTime(2026, 12, 8),
  ),
  Note(
    title: 'Покупки',
    text:
        'Молоко, хлеб, яблоки, чай и продукты для ужина. Не забыть взять многоразовую сумку.',
    date: DateTime(2026, 12, 7),
  ),
  Note(
    title: 'План на неделю',
    text:
        'Понедельник — учёба. Среда — закончить практику. Пятница — повторить темы и подготовить вопросы.',
    date: DateTime(2026, 12, 6),
  ),
  Note(
    title: 'Книга',
    text:
        'Продолжить читать книгу с 84-й страницы. Выписать новые слова и интересные мысли.',
    date: DateTime(2026, 12, 5),
  ),
  Note(
    title: 'Рецепт сырников',
    text:
        'Творог, яйцо, немного сахара и муки. Смешать, сформировать сырники и обжарить на среднем огне.',
    date: DateTime(2026, 12, 4),
  ),
  Note(
    title: 'Идея на выходные',
    text:
        'Сходить в парк, взять с собой термос и сделать несколько фотографий на закате.',
    date: DateTime(2026, 12, 3),
  ),
];

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _openNotes() {
    if (_loginController.text.trim().isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Заполни логин и пароль')));
      return;
    }
    context.router.replace(const NotesRoute());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.edit_note,
                    size: 64,
                    color: Color(0xFFFF8A00),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Войти',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Введи данные, чтобы открыть свои заметки',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 36),
                  const Text('Логин'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _loginController,
                    textInputAction: TextInputAction.next,
                    decoration: _inputDecoration('Введите логин'),
                  ),
                  const SizedBox(height: 18),
                  const Text('Пароль'),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _passwordController,
                    obscureText: _hidePassword,
                    onSubmitted: (_) => _openNotes(),
                    decoration: _inputDecoration('Введите пароль').copyWith(
                      suffixIcon: IconButton(
                        onPressed: () =>
                            setState(() => _hidePassword = !_hidePassword),
                        icon: Icon(
                          _hidePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    height: 52,
                    child: FilledButton(
                      onPressed: _openNotes,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFFF8A00),
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Войти'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) => InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
}

@RoutePage()
class NotesPage extends StatelessWidget {
  const NotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мои заметки')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _notes.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final note = _notes[index];
          return Card(
            child: ListTile(
              title: Text(note.title),
              subtitle: Text(_formatDate(note.date)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.router.push(NoteDetailRoute(note: note)),
            ),
          );
        },
      ),
    );
  }
}

@RoutePage()
class NoteDetailPage extends StatefulWidget {
  const NoteDetailPage({super.key, required this.note});

  final Note note;

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  final _isPinned = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _isPinned.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Заметка')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            widget.note.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(_formatDate(widget.note.date)),
          const SizedBox(height: 24),
          Text(widget.note.text, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 28),
          ValueListenableBuilder<bool>(
            valueListenable: _isPinned,
            builder: (context, isPinned, _) => OutlinedButton.icon(
              onPressed: () => _isPinned.value = !isPinned,
              icon: Icon(isPinned ? Icons.push_pin : Icons.push_pin_outlined),
              label: Text(isPinned ? 'Закреплено' : 'Закрепить'),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatDate(DateTime date) =>
    '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
