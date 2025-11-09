import 'package:anim_search_bar/anim_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:test/pages/login_signin/login_signup_page.dart';
import 'package:test/pages/provider/provider_landing_page.dart';
import 'package:test/pages/seeker/seeker_landing_page.dart';
import 'package:test/provider_management/service_pp.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences pref = await SharedPreferences.getInstance();
  runApp(MultiProvider(providers: [ChangeNotifierProvider(create: (context)=>provider())],child: MyApp(token: pref.getString('token'))));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.token});

  final String? token; // Make token nullable

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late String? role;

  @override
  void initState() {
    super.initState();
    if (widget.token != null) {
      Map<dynamic, dynamic> jwt = JwtDecoder.decode(widget.token!);
      print(jwt);
      role = jwt['role'];
      print(role);
    } else {
      role = null;
    }
  }

  // Generate the color scheme from the seed color
  final ColorScheme colorScheme = ColorScheme.fromSeed(seedColor: Color(0xff3b76f6));
  bool isSearch = true;

  @override
  Widget build(BuildContext context) {
    TextEditingController textController = TextEditingController();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Nexa",
        colorScheme: colorScheme,
        // Optional: Use the color scheme to define other theme properties
        primaryColor: colorScheme.tertiary,
        appBarTheme: AppBarTheme(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: colorScheme.secondary,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: colorScheme.onPrimary,
            backgroundColor: colorScheme.primary,
          ),
        ),
      ),
      home: Scaffold(
        body: (widget.token != null && !JwtDecoder.isExpired(widget.token!))
            ?role == "Seeker" ?LandingPage(token: widget.token!):providerLandingPage(token: widget.token!)
            : AuthScreen(),
      ),
    );
  }
}