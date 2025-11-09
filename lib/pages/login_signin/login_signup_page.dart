
import 'dart:convert';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:lottie/lottie.dart';
import 'package:test/pages/provider/provider_landing_page.dart';
import 'package:test/pages/seeker/seeker_landing_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../api.dart';


class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() {
    return _AuthScreenState();
  }
}

class _AuthScreenState extends State<AuthScreen> {
  final _form = GlobalKey<FormState>();
  var _enteredEmail = "";
  var _enterPassword = "";
  var _enteredPhoneNumber = "";
  var _enteredUserName = "";
  var _isLogedin = true;
  var _isAuthenticating = false;
  var _enteredDescription = "";
  var _enteredExperience = "";
  var _enteredServiceDescription = "";
  var _enteredServiceName = "";
  var _enteredDistrict = "";
  var _enteredAddress = "";
  late SharedPreferences pref;

   var _role = "Seeker";


  @override
  void initState() {
    super.initState();
    initpref();
  }

  void initpref() async{
    pref = await SharedPreferences.getInstance();
  }


  void _submit() async {
    final isValid = _form.currentState!.validate();
    // if (!isValid || !_isLogedin) {
    //   return;
    // }
    _form.currentState!.save();
    try {
      setState(() {
        _isAuthenticating = true;
      });
      if (_isLogedin) {

        var res = await login( _enteredEmail, _enterPassword);
        var decode = jsonDecode(res);
        String token =decode["token"];
        pref.setString('token', token);
        Map<dynamic, dynamic> jwt = JwtDecoder.decode(token);
        var role = jwt["role"];
        if(role=="Seeker")
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context)=>LandingPage(token: token))
        );
        else
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context)=>providerLandingPage(token: token,))
          );


        // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ChatScreen()));
      } else {
        var res = await signUp( _enteredUserName, _enteredEmail, _enterPassword, _enteredPhoneNumber, _role , _enteredAddress , _enteredDistrict);
        var decode = jsonDecode(res);
        var token = decode["token"];
        pref.setString('token',token);
        if(_role == "Provider") {
          var res = await setProviderDescrition( _enteredEmail, _enteredDescription, _enteredExperience, _enteredServiceDescription, _enteredServiceName,token);
          print("Response"+res.toString());
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context)=>providerLandingPage(token: token,))
          );
        }
        else{
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context)=>LandingPage(token: token))
          );
        }
      }
    }  catch (err) {
      setState(() {
        _isAuthenticating = false;
      });
    }
  }
  final double _spacing = 16.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.blue,
      body: Stack(
        children: [
          Container(
            height: 350,
            decoration: BoxDecoration(
              gradient: LinearGradient(
              colors: [
                Colors.blueAccent,
                Colors.blue
              ])
            ),
              child:Padding(
                padding: const EdgeInsets.all(40),
                child: Lottie.asset("assets/loginAnimaion.json",width: double.maxFinite),
              )
          ),
          Padding(
            padding: const EdgeInsets.only(top: 310),
            child: Expanded(
              child: Container(
                height: MediaQuery.of(context).size.height,
                decoration:BoxDecoration(
                  color: Color(0xfff3f5f6),
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(25),topRight: Radius.circular(25)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: ListView(children:[
                    Text(
                      _isLogedin ? "Login" : "Signin",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                    ),
                    Form(
                      key: _form,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: _spacing),
                          if (!_isLogedin) ...[
                            Row(
                              children: [
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      _role = "Provider";
                                    });
                                  },
                                  child: Text(
                                    "Provider",
                                    style: TextStyle(
                                        color: _role == "Provider" ? Colors.blueAccent : Colors.black),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      _role = "Seeker";
                                    });
                                  },
                                  child: Text(
                                    "Seeker",
                                    style: TextStyle(
                                        color: _role == "Seeker" ? Colors.blueAccent : Colors.black),
                                  ),
                                ),
                              ],
                            ),
                          ],
                          TextFormField(
                            decoration: InputDecoration(labelText: "Enter Email Address",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                            validator: (val) {
                              if (val == null || val.trim().isEmpty || !val.contains('@')) {
                                return "Enter a valid email";
                              }
                              return null;
                            },
                            onSaved: (val) {
                              _enteredEmail = val!;
                            },
                            keyboardType: TextInputType.emailAddress,
                            textCapitalization: TextCapitalization.none,
                            autocorrect: false,
                          ),
                          if (!_isLogedin) ...[


                            SizedBox(height: _spacing),
                            TextFormField(
                              decoration: InputDecoration(labelText: "UserName",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                              enableSuggestions: false,
                              validator: (value) {
                                if (value == null || value.isEmpty || value.trim().length < 5) {
                                  return "UserName should have minimum 5 characters";
                                }
                                return null;
                              },
                              onSaved: (value) {
                                _enteredUserName = value!;
                              },
                            ),
                            SizedBox(height: _spacing),
                            TextFormField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(labelText: "Phone Number",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                              enableSuggestions: false,
                              validator: (value) {
                                if (value == null || value.length < 10) {
                                  return "Enter a proper phone number";
                                }
                                return null;
                              },
                              onSaved: (value) {
                                _enteredPhoneNumber = value!;
                              },
                            ),
                            SizedBox(height: _spacing),

                            TextFormField(
                              decoration: InputDecoration(labelText: "Enter Address",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                              enableSuggestions: false,
                              validator: (value) {
                                if (value == null || value.isEmpty ) {
                                  return "Address should be entered";
                                }
                                return null;
                              },
                              onSaved: (value) {
                                _enteredAddress= value!;
                              },
                            ),
                            SizedBox(height: _spacing),

                            TextFormField(
                              decoration: InputDecoration(labelText: "Enter Your District",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                              enableSuggestions: false,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Districe must be entered";
                                }
                                return null;
                              },
                              onSaved: (value) {
                                _enteredDistrict = value!;
                              },
                            ),
                          ],



                          SizedBox(height: _spacing),
                          TextFormField(
                            decoration: InputDecoration(labelText: "Enter Password",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                            validator: (val) {
                              if (val == null || val.trim().length < 6) {
                                return "Password must be at least 6 characters";
                              }
                              return null;
                            },
                            obscureText: true,
                            onSaved: (val) {
                              _enterPassword = val!;
                            },
                          ),

                          if (_role == "Provider" && !_isLogedin && _role !="" ) ...[
                            SizedBox(height: _spacing),
                            Column(
                              children: [
                                TextFormField(
                                  decoration: InputDecoration(labelText: "Enter Description:",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                                  enableSuggestions: false,
                                  validator: (value) {
                                    // Add validation if needed
                                    return null;
                                  },
                                  onSaved: (value) {
                                    _enteredDescription = value!;
                                  },
                                ),
                                SizedBox(height: _spacing),
                                TextFormField(
                                  decoration: InputDecoration(labelText: "Enter Experience:",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                                  keyboardType: TextInputType.number,
                                  enableSuggestions: false,
                                  validator: (value) {
                                    // Add validation if needed
                                    return null;
                                  },
                                  onSaved: (value) {
                                    _enteredExperience = value!;
                                  },
                                ),
                                SizedBox(height: _spacing),
                                TextFormField(
                                  decoration: InputDecoration(labelText: "Enter Service Description:",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                                  enableSuggestions: false,
                                  validator: (value) {
                                    // Add validation if needed
                                    return null;
                                  },
                                  onSaved: (value) {
                                    _enteredServiceDescription = value!;
                                  },
                                ),
                                SizedBox(height: _spacing),
                                TextFormField(
                                  decoration: InputDecoration(labelText: "Enter Service Name:",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))  ),
                                  enableSuggestions: false,
                                  validator: (value) {
                                    // Add validation if needed
                                    return null;
                                  },
                                  onSaved: (value) {
                                    _enteredServiceName = value!;
                                  },
                                ),
                              ],
                            ),
                          ],
                          SizedBox(height: _spacing),
                          !_isAuthenticating
                              ? Center(
                                child: Container(
                                  width:MediaQuery.of(context).size.width*0.9,
                                  child: ElevatedButton(
                                                      onPressed: _submit,
                                                      child: Text(_isLogedin ? "Login" : "Signin"),
                                                    ),
                                ),
                              )
                              : Center(child: CircularProgressIndicator()),
                          SizedBox(height: _spacing),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _isLogedin = !_isLogedin;
                              });
                            },
                            child: Text(
                              _isLogedin ? "Create An Account" : "Already have an account",
                            ),
                          ),
                        ],
                      ),
                    ),]
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


