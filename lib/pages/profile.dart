import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:random_string/random_string.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/support_widget.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String? name, email, image;
  final ImagePicker _picker = ImagePicker();
  File? selectedImage;

  getthesharedpref() async {
    name = await SharedPrefService.getUserName();
    image = await SharedPrefService.getUserImage();
    email = await SharedPrefService.getUserEmail();
    setState(() {});
  }

  @override
  void initState() {
    getthesharedpref();
    super.initState();
  }

  Future getImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          selectedImage = File(pickedFile.path);
          uploadImage();
        });
      } else {
        print('No image selected.');
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  uploadImage() async {
    if (selectedImage != null) {
      String addId = randomAlphaNumeric(10);
      Reference firebaseStorageRef =
          FirebaseStorage.instance.ref().child("ProfileImages").child(addId);

      final UploadTask task = firebaseStorageRef.putFile(selectedImage!);
      var downloadUrl = await (await task).ref.getDownloadURL();

      await SharedPrefService.saveUserImage(downloadUrl);
      setState(() {
        image = downloadUrl;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xfff2f2f2),
        title: Center(
            child: Padding(
          padding: const EdgeInsets.only(right: 50),
          child: Text('Profile', style: SupportWidget.boldTextFieldStyle()),
        )),
      ),
      backgroundColor: const Color(0xfff2f2f2),
      body: name == null
          ? const Center(child: CircularProgressIndicator())
          : Container(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      getImage();
                    },
                    child: Center(
                      child: CircleAvatar(
                        radius: 60,
                        backgroundImage: selectedImage != null
                            ? FileImage(selectedImage!)
                            : image != null
                                ? NetworkImage(image!) as ImageProvider
                                : const AssetImage('assets/images/default.png'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(name!, style: SupportWidget.boldTextFieldStyle()),
                  const SizedBox(height: 10),
                  Text(email!, style: SupportWidget.lightTextFieldStyle()),
                ],
              ),
            ),
    );
  }
}
