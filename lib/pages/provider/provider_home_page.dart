import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../Components/provider_components/query_component.dart';
import '../../api.dart';
import '../login_signin/login_signup_page.dart';

class providerHomePage extends StatefulWidget {
  const providerHomePage({
    super.key,
    required this.token,
    required this.dropdownvalue,
    required this.items,
    required this.endPoint,
  });
  final String token;
  final String dropdownvalue;
  final List<String> items;
  final String endPoint;

  @override
  State<providerHomePage> createState() => _providerHomePageState();
}

class providerData {
  providerData(this.status, this.count);
  final String status;
  final int count;
}

int accepted = 10;
int completed = 30;
int declined = 50;

List<providerData> getChartData() {
  final List<providerData> chartData = [
    providerData("accepted", accepted),
    providerData("completed", completed),
    providerData("declined", declined),
  ];
  return chartData;
}

class _providerHomePageState extends State<providerHomePage> {
  var name = "";

  Future<dynamic> getQuery() async {
    var query = await viewQuery(widget.token, widget.endPoint);
    var data = await jsonDecode(query);
    print("datahello $data");
    return data;
  }

  String safeString(dynamic value) {
    return value != null ? value.toString() : "Unknown";
  }

  @override
  void initState() {
    Map<dynamic, dynamic> jwt = JwtDecoder.decode(widget.token);
    name = jwt["name"];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "\t\tHI $name!",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Text(
                "\t\t\tSeeker Awaits",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xff3b76f6)),
              ),
              FutureBuilder(
                future: getQuery(),
                builder: (ctx, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text("Something Went Wrong"));
                  }
                  if (snapshot.hasData) {
                    var data = snapshot.data['message'];
                    if (data.isEmpty) {
                      return Center(child: Text("No Data"));
                    }
                    if (data.runtimeType == String) {
                      return Center(child: Text(data));
                    }
                    return Expanded(
                      child: ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (ctx, index) {
                          var seekerName = safeString(data[index]["seekername"]);
                          return Padding(
                            padding: const EdgeInsets.all(10),
                            child: GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (ctx) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(20),
                                          topLeft: Radius.circular(20),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(10),
                                        child: SingleChildScrollView(
                                          child: Container(
                                            width: double.maxFinite,
                                            decoration: BoxDecoration(
                                              color: Color(0xfff5f6f7),
                                              borderRadius: BorderRadius.circular(20),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black12,
                                                  spreadRadius: 2,
                                                  blurRadius: 2,
                                                )
                                              ],
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(20),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "$seekerName's order:",
                                                    style: TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 25,
                                                    ),
                                                  ),
                                                  SizedBox(height: 15),
                                                  Padding(
                                                    padding: const EdgeInsets.only(left: 25),
                                                    child: Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          "Service:",
                                                          style: TextStyle(
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: 20,
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            "\t\t\t\t\t" + safeString(data[index]["description"]),
                                                            style: TextStyle(fontWeight: FontWeight.w500),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets.only(left: 25),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          "Service Time:",
                                                          style: TextStyle(fontWeight: FontWeight.bold),
                                                        ),
                                                        Text(
                                                          "\t\t\t" + safeString(data[index]["time"]),
                                                          style: TextStyle(fontWeight: FontWeight.w500),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: const EdgeInsets.only(left: 25),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          "Service Date:",
                                                          style: TextStyle(fontWeight: FontWeight.bold),
                                                        ),
                                                        Text(
                                                          "\t\t\t" + safeString(data[index]["date"]),
                                                          style: TextStyle(fontWeight: FontWeight.w500),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(height: 20),
                                                  widget.items.length == 1
                                                      ? Center(
                                                    child: ElevatedButton(
                                                      onPressed: () {},
                                                      child: Text("Completed"),
                                                    ),
                                                  )
                                                      : Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                    children: [
                                                      ElevatedButton(
                                                        onPressed: () async {
                                                          Navigator.pop(context);
                                                          await updateQuery(widget.token, data[index]["id"], widget.items[0]);
                                                          setState(() {});
                                                        },
                                                        child: Text(widget.items[0]),
                                                      ),
                                                      ElevatedButton(
                                                        onPressed: () async {
                                                          Navigator.pop(context);
                                                          await updateQuery(widget.token, data[index]["id"], widget.items[1]);
                                                          setState(() {});
                                                        },
                                                        child: Text(widget.items[1]),
                                                      ),
                                                      widget.items[1] == "pending"
                                                          ? ElevatedButton(
                                                        onPressed: () {
                                                          FlutterPhoneDirectCaller.callNumber(
                                                              "+91 ${safeString(data[index]["Seekerphone"])}");
                                                          // "+91 6380751005");
                                                        },
                                                        child: Icon(Icons.call),
                                                      )
                                                          : SizedBox.shrink(),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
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
                                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(seekerName),
                                      DropdownButton(
                                        value: widget.dropdownvalue,
                                        icon: const Icon(Icons.keyboard_arrow_down),
                                        items: widget.items.map((String item) {
                                          return DropdownMenuItem(
                                            value: item,
                                            child: Text(item),
                                          );
                                        }).toList(),
                                        onChanged: (String? newValue) async {
                                          await updateQuery(widget.token, data[index]["id"], newValue!);
                                          setState(() {});
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                  return Center(child: Text("No Data"));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
