import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:test/pages/seeker/provider_details_page.dart';
import '../../api.dart';

Map<String, Icon> icons = {
  "plumbing": Icon(Icons.plumbing),
  "tailoring": Icon(Icons.cut),
  "baking": Icon(Icons.cake)
};

class seekerSearchPage extends StatefulWidget {
  const seekerSearchPage({
    Key? key,
    required this.serviceName,
    required this.serviceImage,
    required this.token,
  }) : super(key: key);

  final String serviceName;
  final String serviceImage;
  final String token;

  @override
  State<seekerSearchPage> createState() => _SeekerSearchPageState();
}

class _SeekerSearchPageState extends State<seekerSearchPage> {
  late Future<List<dynamic>> _search;

  Future<List> search() async {
    var res = await getSearch(widget.token, widget.serviceName);
    var decode = jsonDecode(res);
    return decode["message"];
  }

  @override
  void initState() {
    _search = search();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          "Service providers",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _search,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            if(snapshot.error.toString() == "type 'Null' is not a subtype of type 'FutureOr<List<dynamic>>'"){
              return Center(child: Text("No Data"),);
            }
            else{
              return Center(child: Text('Error: ${snapshot.error}'));
            }

          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No Data'));
          }
          else if(snapshot.data == Null){
            return Center(child: Text("No Data"),);
          }
          var data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(15),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => providerDetailsPage(
                          phoneNumber: "9988552233",
                          index: index,
                          serviceImage: widget.serviceImage,
                          name: data[index]["name"],
                          serviceName: data[index]["title"],
                          serviceDes: data[index]["description"],
                          experience: "5",
                          token: widget.token,
                          mail: data[index]["email"],
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          spreadRadius: 0.2,
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    width: double.maxFinite,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(11),
                            child: Hero(
                              tag: index,
                              child: Image.asset(
                                widget.serviceImage,
                                width: double.infinity,
                                height: 200,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    data[index]["name"],
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Text(data[index]["title"]),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(Icons.star),
                                  Text(data[index]["rating"].toString()),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 25),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
