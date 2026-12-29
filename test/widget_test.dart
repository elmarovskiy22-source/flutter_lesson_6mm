import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_lesson_6mm/main.dart';

void main() {
  testWidgets('показывает список заметок', (tester) async {
    await tester.pumpWidget(const NotesApp());
    await tester.pumpAndSettle();

    expect(find.text('Мои заметки'), findsOneWidget);
    expect(find.text('Идеи для проекта'), findsOneWidget);
  });
}
