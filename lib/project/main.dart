import 'package:material_ui/material_ui.dart';
import 'package:notesapp/Providers/auth_provider.dart';
import 'package:notesapp/Providers/notes_provider.dart';
import 'package:notesapp/Providers/profile_provider.dart';
import 'package:notesapp/Screens/Login.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => NotesAppProvider()),
        ChangeNotifierProvider(create: (context) => ProfileAppProvider()),
      ],
      child: MaterialApp(
        home: LoginScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
