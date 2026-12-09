import 'package:material_ui/material_ui.dart';

import '../widgets/profile_widget.dart';
import '../widgets/custom_button.dart';
import '../widgets/animated_counter.dart';
import '../widgets/product_card.dart';
import '../models/app_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AppState appState = AppState();

  @override
  void dispose() {
    appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Widgets'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const ProfileWidget(
                name: 'Віталій Шалівський',
                email: 'student@example.com',
                role: 'Flutter Developer',
              ),
              CustomButton(
                text: 'Привітання',
                color: Colors.blue,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Привіт, Віталію!')),
                  );
                },
              ),
              const SizedBox(height: 15),
              CustomButton(
                text: 'Підтвердити',
                color: Colors.green,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Успішно підтверджено!')),
                  );
                },
              ),
              const SizedBox(height: 20),
              AnimatedCounter(appState: appState),
              ProductCard(appState: appState),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
