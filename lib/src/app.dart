import 'package:live_score/src/imports/core_imports.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final current = _buildMaterialApp(context);
    return ScreenUtilWrapper(child: current);
  }

  Widget _buildMaterialApp(BuildContext context) {
    return MaterialApp.router(
      title: 'Live score',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(primaryColorHex: '#f9aa01'),
      darkTheme: buildDarkTheme(primaryColorHex: '#f9aa01'),
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
      builder: (context, child) {
        Widget current = child!;
        current = SkeletonWrapper(child: current);
        return current;
      },
    );
  }
}