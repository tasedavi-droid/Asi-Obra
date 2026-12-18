import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:asi_obra/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {

    await tester.pumpWidget(const MyApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}

  resetPassword(email: string) {
    return this.afAuth.sendPasswordResetEmail(email);
  }

  async verificarEmailExiste(email: string): Promise<boolean> {
    const snapshot = await this.firestore.collection('usuarios', ref => ref.where('email', '==', email)).get().toPromise();
    return !snapshot?.empty;
  }
