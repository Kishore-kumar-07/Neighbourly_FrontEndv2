import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:test/Components/seeker_components/seeker_carosel_component.dart';
import 'package:test/api.dart';
import 'package:test/pages/seeker/seeker_home_page.dart';
import 'package:test/pages/seeker/seeker_landing_page.dart';
import 'package:readmore/readmore.dart';

class providerDetailsPage extends StatefulWidget {
  providerDetailsPage(
      {super.key,
      required this.index,
      required this.serviceImage,
      required this.serviceName,
      required this.phoneNumber,
      required this.serviceDes,
      required this.experience, required this.token, required this.name,  required this.mail});
  final int index;
  final String serviceImage;
  final String name;
  final String mail;
  final String serviceName;
  final String phoneNumber;
  final String serviceDes;
  final String experience;
  final String token;

  @override
  State<providerDetailsPage> createState() => _providerDetailsPageState();
}

class _providerDetailsPageState extends State<providerDetailsPage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey querySection = GlobalKey();

  bool isSending = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
    }
  }

  late String phone;
  late String name;
  @override
  void initState() {
    Map<dynamic,dynamic> jwt = JwtDecoder.decode(widget.token);
    print("details:"+jwt.toString());
    phone = jwt["phone"];
    name = jwt["name"];


    // TODO: implement initState
    super.initState();
  }

  DateTime Date = DateTime.now();
  var Time = TimeOfDay.fromDateTime(DateTime.now());
  String query = "";

  @override
  Widget build(BuildContext context) {
    var details = widget.serviceDes + "...";
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.serviceName,
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Colors.black),
        actions: [
          IconButton(
              onPressed: () {
                _scrollToSection(querySection);
              },
              icon: Icon(Icons.message))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              Container(
                decoration:  BoxDecoration(
          color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                spreadRadius: 0.2,
                blurRadius: 2,
              )
            ],
          ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Hero(
                            tag: widget.index,
                            child: Image.asset(
                              widget.serviceImage,
                              height: 200,
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                            )),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            widget.serviceName.toUpperCase(),
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                          Opacity(
                              opacity: 0.5,
                              child: ReadMoreText(
                                details,
                                trimLines: 2,
                                textAlign: TextAlign.justify,
                                trimMode: TrimMode.Line,
                                lessStyle: TextStyle(
                                    color: Colors.blueAccent, fontSize: 15),
                                moreStyle: TextStyle(
                                    color: Colors.blueAccent, fontSize: 15),
                              )),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Divider(),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(widget.name),
                              Row(
                                children: [
                                  Icon(Icons.star),
                                  Text("5.0"),
                                ],
                              ),
                            ],
                          ),
                          Text("5 yrs")
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25,),
              Container(
              decoration:  BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
              BoxShadow(
              color: Colors.black12,
              spreadRadius: 0.2,
              blurRadius: 2,
              )
              ],
              ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(Date.day.toString() +
                              "/" +
                              Date.month.toString() +
                              "/" +
                              Date.year.toString()),
                          IconButton(
                              onPressed: () {
                                showDatePicker(
                                        context: context,
                                        firstDate: DateTime.now(),
                                        lastDate: DateTime(3000),
                                        initialDate: Date)
                                    .then((value) => setState(() {
                                          Date = value!;
                                        }));
                              },
                              icon: Icon(Icons.calendar_month))
                        ],
                      ),
                      Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(Time.format(context).toString()),
                          IconButton(
                              onPressed: () {
                                showTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay.now())
                                    .then((value) => setState(() {
                                          Time = value!;
                                        }));
                              },
                              icon: Icon(Icons.watch_later))
                        ],
                      ),

                      TextField(
                        decoration: InputDecoration(
                          border:  OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                      onChanged: (val){
                        query = val;
                      },
                      ), ElevatedButton(onPressed: ( ) async{
                          var date = Date.day.toString() +
                              "/" +
                              Date.month.toString() +
                              "/" +
                              Date.year.toString();
                            var res = await sendQuery( widget.token,widget.mail, date, Time.format(context).toString(), query,name,phone);
                            print("query "+ res);
                            Navigator.pop(context);
                            Navigator.pop(context);
                       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LandingPage(token: widget.token)));
                      }, child: Text("Send Query"))
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
