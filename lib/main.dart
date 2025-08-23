import 'package:breakingbad_block_app/app_router.dart';
import 'package:breakingbad_block_app/presentation/screens/Characters_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MyApp(appRouter: AppRouter()));
}

class MyApp extends StatelessWidget {
  final AppRouter appRouter;
  const MyApp({super.key, required this.appRouter});

  // This widget is the root of yo ur application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => appRouter.charactersCubit,
        child: CharactersScreen(),
      ),
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
