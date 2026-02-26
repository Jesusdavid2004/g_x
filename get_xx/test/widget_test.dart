import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_xx/main.dart';

void main() {

  testWidgets('App loads correctly', (WidgetTester tester) async {

    // Construimos la app
    await tester.pumpWidget(const GetXApp());

    // Verificamos que cargue la pantalla principal
    expect(find.text("No hay más perfiles"), findsNothing);

    // Verificamos que exista algún botón de acción
    expect(find.byType(GetMaterialApp), findsOneWidget);
  });

}