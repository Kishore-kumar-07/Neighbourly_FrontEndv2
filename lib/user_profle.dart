import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:test/pages/login_signin/login_signup_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserDetailsPage extends StatefulWidget {
 const UserDetailsPage({super.key, required this.token});
 final String token;
  @override
  State<UserDetailsPage> createState() => _UserDetailsPageState();
}

class _UserDetailsPageState extends State<UserDetailsPage> {

  @override
  void initState() {
    Map<dynamic,dynamic> jwt = JwtDecoder.decode(widget.token);
    print("jwt"+jwt.toString());
    email = jwt["email"];
    phoneNumber = jwt["phone"];
    name = jwt["name"];
    role = jwt["role"];

    if(role == "provider"){
      serviceName = jwt["serviceName"];
      serviceDescription = jwt["serviceDes"];
      description = jwt["descrition"];
    }


    // TODO: implement initState
    super.initState();
  }
  late  String name;

  late String phoneNumber;

  late String email;

  late String role ;

  late String serviceName ;

   late String serviceDescription ;

  late String description ;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double padding = screenWidth * 0.05;

    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Container(
          padding: EdgeInsets.all(padding),
          margin: EdgeInsets.symmetric(horizontal: padding, vertical: padding),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Center(
                  child: Text(
                    "User Details",
                    style: TextStyle(
                      fontSize: screenWidth * 0.06,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                Center(
                  child: CircleAvatar(
                    radius: screenWidth * 0.15,
                    backgroundImage: AssetImage("assets/user.png"),
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                UserInfoRow(icon: Icons.person, label: "Name", value: name, fontSize: screenWidth * 0.04),
                UserInfoRow(icon: Icons.phone, label: "Phone Number", value: phoneNumber, fontSize: screenWidth * 0.04),
                UserInfoRow(icon: Icons.email, label: "Email", value: email, fontSize: screenWidth * 0.04),
                UserInfoRow(icon: Icons.badge, label: "Role", value: role, fontSize: screenWidth * 0.04),
                if (role == "provider" && role =="seeker") ...[
                  SizedBox(height: screenHeight * 0.02),
                  Text(
                    "Service Details",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.045,
                      color: Colors.blueAccent,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  UserInfoRow(icon: Icons.build, label: "Service Name", value: serviceName, fontSize: screenWidth * 0.04),
                  UserInfoRow(icon: Icons.description, label: "Service Description", value: serviceDescription, fontSize: screenWidth * 0.04),
                  UserInfoRow(icon: Icons.info, label: "Description", value: description, fontSize: screenWidth * 0.04),
                ],
                SizedBox(height: screenHeight * 0.03),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _showLogoutConfirmation(context);
                    },
                    icon: Icon(Icons.logout),
                    label: Text("Logout"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05, vertical: screenHeight * 0.015),
                      textStyle: TextStyle(fontSize: screenWidth * 0.04),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Logout'),
          content: Text('Are you sure you want to log out?'),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();

              },
            ),
            TextButton(
              child: Text('Logout'),
              onPressed: () async{
                late SharedPreferences pref;
                pref = await SharedPreferences.getInstance();
                pref.remove('token');
                Navigator.of(context).pop();
                // Navigator.of(context).pop();
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>AuthScreen()));
              },
            ),
          ],
        );
      },
    );
  }
}

class UserInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final double fontSize;

  UserInfoRow({required this.icon, required this.label, required this.value, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: <Widget>[
          Icon(icon, color: Colors.blueAccent, size: fontSize + 10),
          SizedBox(width: 10),
          Text(
            "$label: ",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: fontSize),
            ),
          ),
        ],
      ),
    );
  }
}
