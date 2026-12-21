import 'package:flutter/material.dart';
import 'package:mini_app/features/home/presentation/home_screen.dart';
import 'package:mini_app/helpers/toast.dart';
import 'package:mini_app/network/api_access.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppRx.init();
  runApp(const MiniShopApp());
}

class MiniShopApp extends StatelessWidget {
  const MiniShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ThemeMode>(
      stream: AppRx.theme.stream,
      initialData: AppRx.theme.stream.value,
      builder: (context, snap) => MaterialApp(
        title: 'Mini Shop',
        debugShowCheckedModeBanner: false,
        scaffoldMessengerKey: scaffoldMessengerKey,
        themeMode: snap.data ?? ThemeMode.system,
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.indigo,
          brightness: Brightness.dark,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
