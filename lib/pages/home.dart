import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:test/pages/provider/provider_landing_page.dart';
import 'package:test/pages/seeker/seeker_landing_page.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.token});
  final String token;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Future role;
  @override

  Future<String?> _getRole() async {
    if (widget.token != null && !JwtDecoder.isExpired(widget.token!)) {
      Map<dynamic, dynamic> jwt = JwtDecoder.decode(widget.token!);
      return jwt['role'];
    }
    return null;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: CircularProgressIndicator(),),
    );
  }
}
