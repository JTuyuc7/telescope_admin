import 'package:flutter/material.dart';

class RadioGroupWidget extends StatefulWidget {
  final String groupValue;
  final String label;
  final List<String> items;
  final Function(String) onItemSelected;

  const RadioGroupWidget(
      {super.key, required this.groupValue, required this.label, required this.items, required this.onItemSelected});

  @override
  State<RadioGroupWidget> createState() => _RadioGroupWidgetState();
}

class _RadioGroupWidgetState extends State<RadioGroupWidget> {
  late String groupValue;

  @override
  void initState() {
    super.initState();
    groupValue = widget.groupValue;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.label, style: Theme
                .of(context)
                .textTheme
                .titleMedium),

            for(int i = 0; i < widget.items.length; i++)
              Row(
                children: [
                  Radio<String>(
                    value: widget.items[i],
                    groupValue: groupValue,
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          groupValue = value;
                        });
                        widget.onItemSelected(value);
                      }
                    },
                  ),
                  Text(widget.items[i]),
                ],
              )

            // ...widget.items.map((item) =>
            //     RadioListTile<String>(
            //       title: Text(item),
            //       value: item,
            //       groupValue: groupValue,
            //       onChanged: (value) {
            //         if (value != null) {
            //           setState(() {
            //             groupValue = value;
            //           });
            //           widget.onItemSelected(value);
            //         }
            //       },
            //     )),
          ],
        ),
      ),
    );
  }
}
