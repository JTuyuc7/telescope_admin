import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shop_t/models/brand_model.dart';
import 'package:shop_t/providers/telescope_provider.dart';
import 'package:shop_t/utils/constants.dart';

import '../customWidgets/radio_group_widget.dart';
import '../models/telescope.dart';
import '../utils/widget_functions.dart';

class AddTelescopePage extends StatefulWidget {
  static const String routeName = 'addTelescope';

  const AddTelescopePage({super.key});

  @override
  State<AddTelescopePage> createState() => _AddTelescopePageState();
}

class _AddTelescopePageState extends State<AddTelescopePage> {
  final _modelController = TextEditingController();
  final _dimensionController = TextEditingController();
  final _weightController = TextEditingController();
  final _lensDiameterController = TextEditingController();
  final _priceController = TextEditingController();
  final _stackController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  BrandModel? brand;
  String? imageLocalPath;
  DateTime? dateTime;
  String mountDescription = TelescopeUtils.mountList.first;
  String focusType = TelescopeUtils.focusList.first;
  String telescopeType = TelescopeUtils.typeList.first;

  @override
  void dispose() {
    _modelController.dispose();
    _dimensionController.dispose();
    _weightController.dispose();
    _lensDiameterController.dispose();
    _priceController.dispose();
    _stackController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveTelescope() async {

    if (imageLocalPath == null) {
      showMessage(context, 'Please select an image for the telescope');
      return;
    }
    if (_formKey.currentState!.validate()) {
      // Implement save logic here
      EasyLoading.show(status: 'Saving telescope...');

      try {
        final imageModel = await Provider.of<TelescopeProvider>(
          context,
          listen: false,
        ).uploadImage(imageLocalPath!);
        // After uploading the image, you can create a TelescopeModel instance and save it to the database
        final telescope = Telescope(
          model: _modelController.text.trim(),
          brand: brand!,
          type: telescopeType,
          focusType: focusType,
          weightInPounds: double.parse(_weightController.text.trim()),
          mountDescription: mountDescription,
          dimension: _dimensionController.text.trim(),
          lestDiameterInMM: double.parse(_lensDiameterController.text.trim()),
          price: double.parse(_priceController.text.trim()),
          stock: int.parse(_stackController.text.trim()),
          avgRating: 0,
          discount: 0,
          thumbnail: imageModel,
          images: [imageModel],
        );

        await Provider.of<TelescopeProvider>(
          context,
          listen: false,
        ).addTelescope(telescope);
        EasyLoading.showSuccess('Telescope added successfully');



        // Navigator.pop(context);
      } catch (e) {
        EasyLoading.showError('Failed to add telescope');
        print('Error adding telescope: $e');
        showMessage(context, 'Error: $e');
      } finally {
        EasyLoading.dismiss();
        // reset form after saving
        _resetFields();
      }
    }
  }

  void _resetFields(){
    _modelController.clear();
    _dimensionController.clear();
    _weightController.clear();
    _lensDiameterController.clear();
    _priceController.clear();
    _stackController.clear();
    _descriptionController.clear();
    brand = null;
    imageLocalPath = null;
    dateTime = null;
    mountDescription = TelescopeUtils.mountList.first;
    focusType = TelescopeUtils.focusList.first;
    telescopeType = TelescopeUtils.typeList.first;
    // Reset the image picker
    setState(() {
      imageLocalPath = null;
    });
  }

  void getImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source, imageQuality: 50);
    if (pickedFile != null) {
      setState(() {
        imageLocalPath = pickedFile.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Telescope'),
        actions: [
          IconButton(icon: const Icon(Icons.done), onPressed: _saveTelescope),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Card(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  imageLocalPath == null
                      ? const Icon(Icons.image, size: 100)
                      : Image.file(
                          File(imageLocalPath!),
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                  const Text(
                    'Select Telescope image from',
                    textAlign: TextAlign.center,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          getImage(ImageSource.camera);
                        },
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Camera'),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          getImage(ImageSource.gallery);
                        },
                        icon: const Icon(Icons.browse_gallery),
                        label: const Text('Gallery'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Consumer<TelescopeProvider>(
                  builder: (context, telescopeProvider, child) =>
                      DropdownButtonFormField<BrandModel>(
                        items: telescopeProvider.brandList
                            .map(
                              (value) => DropdownMenuItem<BrandModel>(
                                value: value,
                                child: Text(value.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          print('Selected brand: ${value?.name}');
                          brand = value;
                        },
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          // labelText: 'Select brand',
                        ),
                        hint: const Text('Select brand'),
                        value: brand,
                        validator: (value) {
                          if (value == null) {
                            return 'Please select a brand';
                          }
                          return null;
                        },
                      ),
                ),
              ),
            ),
            RadioGroupWidget(
              label: 'Telescope Type',
              items: TelescopeUtils.typeList,
              groupValue: telescopeType,
              onItemSelected: (value) {
                telescopeType = value;
              },
            ),
            RadioGroupWidget(
              label: 'Mount Type',
              items: TelescopeUtils.mountList,
              groupValue: mountDescription,
              onItemSelected: (value) {
                mountDescription = value;
              },
            ),
            RadioGroupWidget(
              label: 'Focus Type',
              items: TelescopeUtils.focusList,
              groupValue: focusType,
              onItemSelected: (value) {
                focusType = value;
              },
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _modelController,
                decoration: const InputDecoration(
                  labelText: 'Model',
                  filled: true,
                  border: InputBorder.none,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the model';
                  }
                  return null;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _dimensionController,
                decoration: const InputDecoration(
                  labelText: 'Dimension',
                  filled: true,
                  border: InputBorder.none,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Field cannot be empty';
                  }
                  return null;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Weight (lb)',
                  filled: true,
                  border: InputBorder.none,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Field cannot be empty';
                  }
                  return null;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _lensDiameterController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Lens Diameter (in)',
                  filled: true,
                  border: InputBorder.none,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Field cannot be empty';
                  }
                  return null;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Price (\$)',
                  filled: true,
                  border: InputBorder.none,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Field cannot be empty';
                  }
                  return null;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _stackController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Stack',
                  filled: true,
                  border: InputBorder.none,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Field cannot be empty';
                  }
                  return null;
                },
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: TextFormField(
            //     controller: _descriptionController,
            //     maxLines: 4,
            //     decoration: const InputDecoration(
            //       labelText: 'Description',
            //       filled: true,
            //       border: InputBorder.none,
            //     ),
            //     validator: (value) {
            //       if (value == null || value.isEmpty) {
            //         return 'Field cannot be empty';
            //       }
            //       return null;
            //     },
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
