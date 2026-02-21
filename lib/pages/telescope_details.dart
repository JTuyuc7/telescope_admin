import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shop_t/models/telescope.dart';
import 'package:shop_t/providers/telescope_provider.dart';
import 'package:shop_t/utils/widget_functions.dart';

import '../customWidgets/image_holder_view.dart';
import '../models/image_model.dart';
import '../utils/constants.dart';
import '../utils/helper_functions.dart';
import 'description_page.dart';

class TelescopeDetails extends StatefulWidget {
  static const String routeName = 'telescope_details';
  final String telescopeId;

  const TelescopeDetails({super.key, required this.telescopeId});

  @override
  State<TelescopeDetails> createState() => _TelescopeDetailsState();
}

class _TelescopeDetailsState extends State<TelescopeDetails> {
  late Telescope telescope;
  late TelescopeProvider provider;

  @override
  void didChangeDependencies() {
    provider = Provider.of<TelescopeProvider>(context, listen: false);

    telescope = provider.getTelescopeById(widget.telescopeId);
    super.didChangeDependencies();
  }

  void getImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);
    if (image != null) {
      EasyLoading.show(status: 'Uploading image...');
      final newImage = await provider.uploadImage(image.path);
      telescope.images.add(newImage);

      provider
          .updateTelescopeField(
            telescope.id!,
            'images',
            toImageMapList(telescope.images),
          )
          .then((value) {
            showMessage(context, 'Image added successfully');
            setState(() {});
          })
          .catchError((error) {
            showMessage(context, 'Failed to add image: $error');
          });
      EasyLoading.dismiss();
    }
  }

  void _showImageOnDialog(ImageModel image) {
    // showDialog(
    //
    //   context: context,
    //   builder: (context) => Dialog(
    //     child: CachedNetworkImage(
    //       imageUrl: image.downloadUrl,
    //       placeholder: (context, url) =>
    //       const Center(child: CircularProgressIndicator()),
    //       errorWidget: (context, url, error) =>
    //       const Icon(Icons.error, size: 50),
    //     ),
    //   ),
    //
    // );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: CachedNetworkImage(
          imageUrl: image.downloadUrl,
          placeholder: (context, url) =>
              const Center(child: CircularProgressIndicator()),
          errorWidget: (context, url, error) =>
              const Icon(Icons.error, size: 50),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('Close'),
          ),
          IconButton(
            onPressed: () async {
              Navigator.pop(context);
              EasyLoading.show(status: 'Deleting image...');
              try {
                await provider.deleteImage(telescope.id!, image);
                telescope.images.remove(image);
                await provider.updateTelescopeField(
                  telescope.id!,
                  'images',
                  toImageMapList(telescope.images),
                );
                setState(() {});
              } catch (error) {
                showMessage(context, 'Failed to delete image: $error');
              } finally {
                EasyLoading.dismiss();
              }
            },
            icon: Icon(Icons.delete, color: Colors.red),
          ),
        ],
      ),
    );
  }

  void _showDescriptionInformation(Telescope telescope) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Description'),
        content: Text(telescope.description ?? 'No description available.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          if (telescope.description != null)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                context.goNamed(DescriptionPage.routeName, extra: telescope.id);
              },
              child: const Text('Edit'),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          telescope.model,
          style: const TextStyle(overflow: TextOverflow.ellipsis),
        ),
      ),
      body: ListView(
        children: [
          CachedNetworkImage(
            width: double.infinity,
            height: 200,
            imageUrl: telescope.thumbnail.downloadUrl,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) =>
                const Icon(Icons.error, size: 50),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: 100,
            child: Card(
              child: ListView(
                padding: const EdgeInsets.all(8),
                scrollDirection: Axis.horizontal,
                children: [
                  FloatingActionButton.small(
                    onPressed: () {
                      getImage(ImageSource.gallery);
                    },
                    tooltip: 'Add additional images',
                    child: const Icon(Icons.add),
                  ),
                  if (telescope.images.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Center(
                        child: Text(
                          'Add other images',
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(color: Colors.grey),
                        ),
                      ),
                    ),
                  ...telescope.images.map(
                    (e) => ImageHolderView(
                      imageModel: e,
                      onImagePressed: () {
                        _showImageOnDialog(e);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              telescope.description == null
                  ? context.goNamed(
                      DescriptionPage.routeName,
                      extra: telescope.id,
                    )
                  : _showDescriptionInformation(telescope);
            },
            child: Text(
              telescope.description == null
                  ? 'Add description'
                  : 'Edit description',
            ),
          ),
          ListTile(
            title: Text(telescope.brand.name),
            subtitle: Text(telescope.model),
          ),
          ListTile(
            title: Text(
              'Sale price (with discount), $currencySymbol${priceAfterDiscount(telescope.price, telescope.discount).toString()}',
            ),
            subtitle: Text('Original price: $currencySymbol${telescope.price}'),
            trailing: IconButton(
              onPressed: () {
                showSingleTextInputDialog(
                  context: context,
                  title: 'Edit Price',
                  onSubmit: (value) {
                    EasyLoading.show(status: 'Please wait...');
                    try {
                      final newPrice = double.parse(value);
                      provider.updateTelescopeField(
                        telescope.id!,
                        'price',
                        newPrice,
                      );
                      showMessage(context, 'Price updated successfully');
                      setState(() {
                        telescope.price = newPrice;
                      });
                    } catch (error) {
                      showMessage(context, 'Invalid price: $error');
                    } finally {
                      EasyLoading.dismiss();
                    }
                  },
                );
              },
              icon: const Icon(Icons.edit),
            ),
          ),
          ListTile(
            title: Text('Discount, ${telescope.discount}%'),
            subtitle: Text('Original price: $currencySymbol${telescope.price}'),
            trailing: IconButton(
              onPressed: () {
                showSingleTextInputDialog(
                  context: context,
                  title: 'Edit Discount',
                  onSubmit: (value) {
                    EasyLoading.show(status: 'Please wait...');
                    try {
                      final newDiscount = double.parse(value);
                      if (newDiscount < 0 || newDiscount > 100) {
                        throw 'Discount must be between 0 and 100';
                      }
                      provider.updateTelescopeField(
                        telescope.id!,
                        'discount',
                        newDiscount,
                      );
                      showMessage(context, 'Discount updated successfully');
                      setState(() {
                        telescope.discount = newDiscount;
                      });
                    } catch (error) {
                      showMessage(context, 'Invalid discount: $error');
                    } finally {
                      EasyLoading.dismiss();
                    }
                  },
                );
              },
              icon: const Icon(Icons.edit),
            ),
          ),
          ListTile(
            title: Text('Stock, ${telescope.stock}'),
            subtitle: Text('Original price: $currencySymbol${telescope.price}'),
            trailing: IconButton(
              onPressed: () {
                showSingleTextInputDialog(
                  context: context,
                  title: 'Edit Stock',
                  onSubmit: (value) {
                    EasyLoading.show(status: 'Please wait...');
                    try {
                      final newStock = int.parse(value);
                      if (newStock < 0) {
                        throw 'Stock cannot be negative';
                      }
                      provider.updateTelescopeField(
                        telescope.id!,
                        'stock',
                        newStock,
                      );
                      showMessage(context, 'Stock updated successfully');
                      setState(() {
                        telescope.stock = newStock;
                      });
                    } catch (error) {
                      showMessage(context, 'Invalid stock: $error');
                    } finally {
                      EasyLoading.dismiss();
                    }
                  },
                );
              },
              icon: const Icon(Icons.edit),
            ),
          ),
        ],
      ),
    );
  }
}
