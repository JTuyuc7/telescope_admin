import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:shop_t/providers/telescope_provider.dart';
import 'package:shop_t/utils/widget_functions.dart';

class BrandPage extends StatelessWidget {
  static const String routeName = 'brand';

  const BrandPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showSingleTextInputDialog(
            context: context,
            title: 'Add brand',
            onSubmit: (value) {
              EasyLoading.show(status: 'Adding brand...');
              Provider.of<TelescopeProvider>(
                context,
                listen: false,
              ).addBrand(value);
              EasyLoading.dismiss();
              showMessage(context, 'Brand added successfully');
            },
          );
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(title: const Text('Brand')),
      body: Consumer<TelescopeProvider>(
        builder: (context, telescopeProvider, child) =>
            telescopeProvider.brandList.isEmpty
            ? const Center(child: Text('No brands available yet'))
            : ListView.builder(
                itemCount: telescopeProvider.brandList.length,
                itemBuilder: (context, index) {
                  final brand = telescopeProvider.brandList[index];
                  return ListTile(
                    title: Text(brand.name),
                    // subtitle: Text('ID: ${brand.id}'),
                  );
                },
              ),
      ),
    );
  }
}
