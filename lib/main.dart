import 'package:material_ui/material_ui.dart';
import 'app.dart';
import 'data/connection/connection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final db = constructDb();
  runApp(GokigenMemoApp(db: db));
}
