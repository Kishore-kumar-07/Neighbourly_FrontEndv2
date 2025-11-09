import 'package:flutter/material.dart';
import 'package:test/api.dart';
import 'package:test/provider_management/service_pp.dart';
import 'package:provider/provider.dart';

class queryComponent extends StatefulWidget {
  const queryComponent(
      {super.key,
      required this.items,
      required this.dropdownvalue,
      required this.seekerEmail,
      required this.date,
      required this.time,
      required this.description, required this.token, required this.id});
  final List<String> items;
  final String dropdownvalue;
  final String seekerEmail;
  final String date;
  final String time;
  final String description;
  final String token;
  final String id;

  @override
  State<queryComponent> createState() => _queryComponentState();
}

class _queryComponentState extends State<queryComponent> {
  var val = "";

  @override
  void initState() {
    // TODO: implement initState
    val = widget.dropdownvalue;
  }


  @override
  Widget build(BuildContext Context) {
    return Consumer<provider>(
      builder: (BuildContext context, provider value, Widget? child) => Container(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ExpansionTile(
            title: Container(
              width: 150,
              color: Colors.blueAccent,
              child: Row(
                children: [
                  Text(widget.seekerEmail),
                  DropdownButton(
                    value: val,
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: widget.items.map((String items) {
                      return DropdownMenuItem(
                        value: items,
                        child: Text(items),
                      );
                    }).toList(),

                    onChanged: (String? newValue) {
                      setState(() async {
                        val = newValue!;
                        await updateQuery(widget.token, widget.id, val);
                        value.setRes();
                      });
                      setState(() {

                      });
                    },
                  ),
                ],
              ),
            ),
            children: [
              Text(widget.date),
              Text(widget.time),
              Text(widget.description)
            ],
          ),
        ),
      ),
    );
  }
}
