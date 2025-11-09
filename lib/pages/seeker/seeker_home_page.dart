import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:test/Components/seeker_components/search_component.dart';
import 'package:test/Components/seeker_components/services_component.dart';
import 'package:test/Components/seeker_components/top_provider_component.dart';
import 'package:test/pages/seeker/provider_details_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Components/seeker_components/seeker_carosel_component.dart';
import '../../api.dart';
import '../login_signin/login_signup_page.dart';

class seekerHomePage extends StatefulWidget {
  const seekerHomePage({super.key,required this.token});
  final String token;
  @override
  State<seekerHomePage> createState() {
    return _seekerHomePageState();
  }
}




class _seekerHomePageState extends State<seekerHomePage> {


  //bottom Nav bar
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
  TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  static const List<Widget> _widgetOptions = <Widget>[
    Text(
      'Index 0: Home',
      style: optionStyle,
    ),
    Text(
      'Index 1: Business',
      style: optionStyle,
    ),
    Text(
      'Index 2: School',
      style: optionStyle,
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }


  Map<String,String> searchImage = {
    "developer":"assets/Developer.jpg",
    "plumbing":"assets/plumbing.jpeg",
    "baking": "assets/Baking.jpeg",
    "tailoring":"assets/Tailor.jpeg",
    "event management":"assets/Event Management.jpeg",
    "artist":"assets/Artist.jpeg",
    "mechanic":"assets/Mechanic.jpeg"
  };
  List<String> lables= ["developer","plumbing","baking","tailoring","event management","artist","mechanic"];



  var isSearch = false;
  late FocusNode _focusNode;
  bool _isFocused = false;
  late List<dynamic> _ratings;
  List<dynamic> _search = [];
  var searchWord = "";
  late dynamic name;
  Future<List> Ratings() async{
    var res = await getRatings(widget.token);
    var decode = await jsonDecode(res);
    // print("rsssss***************************************:"+decode["message"].toString());
    _ratings = decode["message"];
    print("Rate===============================:"+_ratings.toString());
     return decode["message"];
  }

  Future<List> Search(String search) async{
    var res = await getSearch(widget.token,search);
    print("Res"+res);
    var decode = await jsonDecode(res);
    // print("rsssss***************************************:"+decode["message"].toString());
    setState(() {
      return decode["message"];
    });

    return decode["message"];

    // print("Rate===============================:"+_search.toString());
  }

  @override
  void initState() {
   print("token ${widget.token}");
    Map<dynamic,dynamic> jwt = JwtDecoder.decode(widget.token);
    print(jwt);
    name = jwt['name'];
    print("Name ${name}");
    _focusNode = FocusNode();

    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
    _ratings = [];
    Ratings();

    print("checkkkkkk " + _search.toString());
    super.initState();
  }


  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    List<servicesComponent> services = [
      servicesComponent(serviceName: "Plumbing", img:"assets/plumbing.jpeg", color: Color(0xffEEEEEE), iconColor: Colors.black, token: widget.token),
      servicesComponent(serviceName: "Baking", img:"assets/Baking.jpeg", color: Color(0xffE6A4B4), iconColor: Color(0xffFF90BC),  token: widget.token),
      servicesComponent(serviceName: "Tailoring", img:"assets/Tailor.jpeg", color: Color(0xffC3E2C2), iconColor: Color(0xff739072), token: widget.token),
      servicesComponent(serviceName: "Developer", img:"assets/Developer.jpg", color: Colors.black, iconColor: Colors.white, token: widget.token),
      servicesComponent(serviceName: "Event Management", img:"assets/Event Management.jpeg", color: Colors.black, iconColor: Colors.white, token: widget.token),
      servicesComponent(serviceName: "Artist", img:"assets/Artist.jpeg", color: Colors.black, iconColor: Colors.white, token: widget.token),
      servicesComponent(serviceName: "Mechanic", img:"assets/Mechanic.jpeg", color: Colors.black, iconColor: Colors.white, token: widget.token),
    ];

    // print(JwtDecoder.decode("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbWFpbCI6ImFhQGdtYWlsLmNvbSIsImV4cCI6MTcxNzQzNzI5NiwibmFtZSI6ImFhYWFhIiwicm9sZSI6IlByb3ZpZGVyIn0.9kmeZNpISuGxvyva7ojqm-jL6TKn-n0dxxPIOWuYWrs"));
    final pageController = PageController();

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      body: Padding(
          padding: const EdgeInsets.all(0),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Text(
                              "\t\tHi ${name}!",
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),

                          ],
                        ),
                        Center(
                          child: Text(
                            "\t\t\tWhat is UR Desired Service",
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xff3b76f6)),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // SizedBox(height: height * 0.01),
                 Stack(
                   children: [
                     !_focusNode.hasFocus?
                     Column(children: [
                       seekerLandingPage(),
                       // SizedBox(height: 0),
                       Padding(
                         padding: const EdgeInsets.symmetric(horizontal: 14),
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text("\tServices:",style: TextStyle(fontSize: 17,fontWeight: FontWeight.bold,color: Colors.grey.shade600),),
                             Container(
                               height: 320,
                               // Fixed height to avoid overflow
                               child: GridView.builder(
                                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,crossAxisSpacing: 10,  childAspectRatio: 0.9,),
                                 itemCount: services.length,
                                 itemBuilder: (ctx, i) {
                                   return services[i];
                                 },
                               ),
                             ),
                           ],
                         ),
                       ),
                     ],):Padding(
                       padding: const EdgeInsets.only(top: 50),
                       child: Column(
                         children: [
                           Padding(
                             padding: const EdgeInsets.only(top:8.0),
                             child: Container(
                               height: height,
                               child: ListView.builder(itemBuilder: (ctx,i){
                                 print("_search$_search");
                                 return GestureDetector(
                                     onTap: (){
                                       Navigator.push(context,MaterialPageRoute(builder: (context)=>providerDetailsPage(index: i , serviceImage:searchImage[lables.firstWhere((s)=>_search[i]["title"].contains(s))]!, name: _search[i]["name"], serviceName:_search[i]["title"] , phoneNumber: "9999", serviceDes: _search[i]["serviceDescription"], experience: "5", token: widget.token, mail: _search[i]["email"],)));
                                     },
                                     child:searchComponent(name: _search[i]["name"], experience: _search[i]["experience"], service: _search[i]["title"], rating: _search[i]["rating"].toString(), image: searchImage[lables.firstWhere((s)=>_search[i]["title"].contains(s))]!,)
                                 );
                               },itemCount: _search.length,),
                             ),
                           ),
                         ],
                       ),
                     ),
                     Center(
                       child: AnimatedContainer(
                         duration: Duration(milliseconds: 350),
                         width: width*0.85,
                         decoration: BoxDecoration(
                           color: Colors.white,
                           borderRadius: BorderRadius.circular(50),
                           boxShadow: [
                             BoxShadow(
                               color: Colors.black12,
                               spreadRadius:!_focusNode.hasFocus? 3:0,
                               blurRadius: !_focusNode.hasFocus?3:0,
                             )
                           ],
                         ),
                         margin: EdgeInsets.only(top: !_focusNode.hasFocus? 300 : 10),
                         child: TextField(
                           focusNode: _focusNode,
                           onChanged: (val) {
                             setState(()async {
                               searchWord = val;
                               _search = await Search(searchWord);
                               if(val == ""){
                                 setState(() {
                                   _search = [];
                                 });
                               }
                             });
                           },
                           decoration: InputDecoration(
                             prefixIcon: Padding(
                               padding: const EdgeInsets.only(right: 5),
                               child: GestureDetector(child: Icon(Icons.search)),
                             ),
                             contentPadding: EdgeInsets.symmetric(horizontal:10),
                             labelText: "Search",
                             border: OutlineInputBorder(
                               borderSide: const BorderSide(color: Colors.black, width: 2),
                               borderRadius: BorderRadius.circular(50),
                             ),
                           ),
                         ),
                       ),
                     ),
                   ],
                 ),

                  // SizedBox(height: height * 0.01),
                ],
              ),
            ),
          ),
        ),
    );
  }
}
