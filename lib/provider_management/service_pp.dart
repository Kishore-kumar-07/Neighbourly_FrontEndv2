import 'dart:convert';

import 'package:flutter/cupertino.dart';

import '../api.dart';

class provider extends ChangeNotifier {
  var tokens = "";
  void setToken(token){
    tokens =  token;
  }
  void setRes(){
    res = getQuery();
  }


   Future<dynamic> getQuery() async {
    var query = await viewQuery(tokens,"pending");
    var data = await jsonDecode(query);
    print("data $data");
    return data;
  }

  late Future<dynamic> res = getQuery();
}