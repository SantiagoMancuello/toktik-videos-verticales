import 'package:flutter/material.dart';
import 'package:toktik/presentation/screens/discover/discover_screen.dart';
import 'package:toktik/presentation/screens/discover/providers/discover_provider.dart';
import 'config/theme/theme.dart';
import 'package:provider/provider.dart';
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
        return MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (_) => DiscoverProvider()..loadNextPage()),
            ],
          child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme().themeData,
              title: 'TokTik',
              home:DiscoverScreen(),
          ),
        );    
    }
}
