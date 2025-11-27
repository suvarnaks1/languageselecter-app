import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talksecondapp/l10n/app_localizations.dart';
import 'package:talksecondapp/provider/providert.dart';
// Add this import for the Global localization delegates
import 'package:flutter_localizations/flutter_localizations.dart'; 

// Import the provider file

void main() {
  runApp(
    // 2. WRAP THE PROVIDER IN DEVICE PREVIEW
    DevicePreview(
      enabled: true, // Set to false for production release
      builder: (context) => ChangeNotifierProvider(
        create: (context) => LanguageProvider(),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
 const MyApp({super.key});

 @override
 Widget build(BuildContext context) {
 // Listen to the current locale from the provider
 final locale = context.watch<LanguageProvider>().currentLocale;

return MaterialApp(
 title: 'Simple Three-Page UI',
 theme: ThemeData(
 primarySwatch: Colors.blue,
 ),
 
 // Use the locale from the provider
 locale: locale, 

 // REMOVE 'const' HERE:
 localizationsDelegates: [
 AppLocalizations.delegate,
 GlobalMaterialLocalizations.delegate,
 GlobalWidgetsLocalizations.delegate,
 GlobalCupertinoLocalizations.delegate,
 ],

 // Add all supported locales
supportedLocales: LanguageProvider.supportedLocales,

 home: const MainScreen(),
 );
 }
}

// ... Rest of the code remains the same ...
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0; // Tracks the currently selected page index

  // List of the three pages
  static const List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    ExplorePage(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Three Pages Demo'),
        backgroundColor: Colors.blueAccent,
      ),
      
      // Displays the current page based on _selectedIndex
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      
      // The Navigation Bar at the bottom
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex, // Highlights the current icon
        selectedItemColor: Colors.blueAccent,
        onTap: _onItemTapped, // Function to change the page
      ),
    );
  }
}

// --- PAGE 1: HOME ---
// --- PAGE 1: HOME (WITH LANGUAGE SWITCHING) ---

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Get the localization instance. This allows access to strings like 'helloMessage'.
    final l10n = AppLocalizations.of(context)!;
    
    // 2. Get the provider instance to call the setLocale method (listen: false)
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);

    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.home_filled,
              size: 80,
              color: Colors.blueGrey,
            ),
            const SizedBox(height: 20),
            
            // Display the localized message from your ARB files
            // (Assumes you defined 'helloMessage' in your app_en.arb, app_hi.arb, etc.)
            Text(
              l10n.helloMessage, 
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            
            // --- LANGUAGE SWITCH BUTTONS ---
            Text(
              'Select Language:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 10),

            // English Button: Calls setLocale('en')
            ElevatedButton(
              onPressed: () => languageProvider.setLocale(const Locale('en')),
              child: const Text('English (en)'),
            ),
            const SizedBox(height: 8),

            // Hindi Button: Calls setLocale('hi')
            ElevatedButton(
              onPressed: () => languageProvider.setLocale(const Locale('hi')),
              child: const Text('हिन्दी (hi)'),
            ),
            const SizedBox(height: 8),

            // Malayalam Button: Calls setLocale('ml')
            ElevatedButton(
              onPressed: () => languageProvider.setLocale(const Locale('ml')),
              child: const Text('മലയാളം (ml)'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- PAGE 2: EXPLORE ---

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.travel_explore,
              size: 80,
              color: Colors.orange,
            ),
            const SizedBox(height: 10),
            Text(
              'Explore New Things',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
    );
  }
}

// --- PAGE 3: PROFILE ---

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.account_circle,
              size: 80,
              color: Colors.teal,
            ),
            const SizedBox(height: 10),
            Text(
              'User Profile Settings',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
    );
  }
}