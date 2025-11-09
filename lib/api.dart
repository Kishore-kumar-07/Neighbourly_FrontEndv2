import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
final url = dotenv.env["url"];

login(String mail,String pass) async {
  print("check");
  http.Response response = await http.post(
      Uri.parse("$url/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email":mail,
        "password":pass
      })
  );
  print("success");
  return response.body;
}

signUp( String name, String mail,String pass,String contact,String role,String address,String district) async {
  http.Response response = await http.post(
    Uri.parse("$url/signup"),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "email":mail,
      "password":pass,
      "phone":contact,
      "name":name,
      "role":role,
      "address":address,
      "district" : district
    }
    ),
  );
  return response.body;
}

setProviderDescrition(String mail, String description, String experience,String serviceDes,String serviceName,String token) async {
  print("check : $token");
  http.Response response = await http.post(
    Uri.parse("$url/setProvider"),
    headers: {"Content-Type": "application/json","Authorization":token},
    body: jsonEncode({
      "email":mail,
      "description":description,
      "experience":experience,
      "serviceDescription":serviceDes,
      "title":serviceName
    }
    ),
  );
  return response.body;
}



getRatings( String token) async{
  http.Response response = await http.get(
    Uri.parse("$url/topRatedProviders"),
    headers: {
      'Authorization': token,
    },
  );
  return response.body;
}

getSearch(String token,String title) async{
  http.Response response = await http.post(
     Uri.parse("$url/searchService"),
    headers: {
      "Content-Type": "application/json",
      "Authorization" : token
    },
    body:  jsonEncode({
      "title":title
    })
  );

  return response.body;
}

sendQuery(String token,String mail,String date,String time, String description,String SeekerName,String SeekerPhone) async{
  http.Response response = await http.post(
      Uri.parse("$url/buyService"),
      headers: {
        "Content-Type": "application/json",
        "Authorization" : token
      },
      body:  jsonEncode({
        "providerEmail" :mail,
        "date":date,
        "time":time,
        "description":description,
        "SeekerName":SeekerName,
        "SeekerPhone":SeekerPhone
      })
  );

  return response.body;
}

viewQuery(String token,String status) async{
  http.Response response = await http.get(
      Uri.parse("$url/viewServices/${status}"),
      headers: {
        "Authorization" : token
      },
  );
  print("-----------------------------------------------------------------------------------------------------------");
  print(response.body);
  return response.body;
}

updateQuery(String token,String id,String status) async{
  http.Response response = await http.post(
    Uri.parse("$url/updateService/${id}/${status}"),
    headers: {
      "Authorization" : token
    },
  );
  return response.body;

}
