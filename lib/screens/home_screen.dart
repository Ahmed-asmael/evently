import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../core/event_store.dart';
import 'event_form_screen.dart';
import 'favorite_tab.dart';
import 'home_tab.dart';
import 'profile_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge(
        [AppSettings.isArabic, AppSettings.themeMode, EventStore.events],
      ),
      builder: (context, _) {
        final t = AppSettings.text;

        return Scaffold(
          body: SafeArea(
            child: [HomeTab(), FavoriteTab(), ProfileTab()][index],
          ),
          floatingActionButton: FloatingActionButton(
            shape: const CircleBorder(),
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Colors.white,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const EventFormScreen()),
            ),
            child: const Icon(Icons.add),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: index,
            onTap: (value) => setState(() => index = value),
            selectedItemColor: Theme.of(context).colorScheme.primary,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined),
                activeIcon: const Icon(Icons.home),
                label: t('Home', 'الرئيسية'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.favorite_border),
                activeIcon: const Icon(Icons.favorite),
                label: t('Favorite', 'المفضلة'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.person_outline),
                activeIcon: const Icon(Icons.person),
                label: t('Profile', 'حسابي'),
              ),
            ],
          ),
        );
      },
    );
  }
}