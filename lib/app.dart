import 'core/config/config.dart';
import 'core/shared/shared.dart';
import 'features/dashboard/presentation/bloc/navigation_bloc.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<NavigationBloc>(),
      child: MaterialApp(
        title: 'Temp CA Bottom Nav',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const DashboardPage(),
      ),
    );
  }
}

