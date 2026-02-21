import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:shop_t/providers/telescope_provider.dart';
import 'package:shop_t/utils/widget_functions.dart';

class DescriptionPage extends StatefulWidget {
  static const String routeName = 'description';
  final String id;

  const DescriptionPage({super.key, required this.id});

  @override
  State<DescriptionPage> createState() => _DescriptionPageState();
}

class _DescriptionPageState extends State<DescriptionPage> {
  final _controller = TextEditingController();
  String? description;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    description = Provider.of<TelescopeProvider>(
      context,
      listen: false,
    ).getTelescopeById(widget.id).description;
    if (description != null) {
      _controller.text = description!;
    }
    super.didChangeDependencies();
  }

  void _saveDescription() {
    if (_controller.text.trim().isEmpty) {
      showMessage(context, 'Description cannot be empty');
      return;
    }
    EasyLoading.show(status: 'Saving description...');
    Provider.of<TelescopeProvider>(
      context,
      listen: false,
    ).updateTelescopeField(widget.id, 'description', _controller.text);
    EasyLoading.dismiss();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Description'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () {
              _saveDescription();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextField(
          controller: _controller,
          maxLines: null,
          decoration: const InputDecoration(
            hintText: 'Enter description here',
            border: OutlineInputBorder(),
          ),
        ),
      ),
    );
  }
}
