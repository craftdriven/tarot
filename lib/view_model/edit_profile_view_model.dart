import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tarrot/models/user_model.dart';

import '../resources/service/service_constants.dart';
import '../utils/utils.dart';

class EditProfileViewModel extends ChangeNotifier {
  String _selectedGender = 'male';

  // IMAGE PICKER FROM LOCAL STORAGE
  final picker = ImagePicker();

  File? _image;

  File? get image => _image;

  // LOADING PRIVATE
  bool _isLoading = false;

  // GETTER LOADING
  bool get isLoading => _isLoading;

  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _dobController;
  late TextEditingController _locationController;
  late TextEditingController _zipCodeController;

  TextEditingController get nameController => _nameController;
  String get selectedGender => _selectedGender;

  TextEditingController get phoneController => _phoneController;
  TextEditingController get emailController => _emailController;
  TextEditingController get dobController => _dobController;
  TextEditingController get locationController => _locationController;
  TextEditingController get zipCodeController => _zipCodeController;

  EditProfileViewModel() {
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _dobController = TextEditingController();
    _locationController = TextEditingController();
    _zipCodeController = TextEditingController();
  }

  void setSelectedGender(String gender) {
    _selectedGender = gender;
    notifyListeners();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    _locationController.dispose();
    _zipCodeController.dispose();
    super.dispose();
  }

  // UPLOAD IMAGE TO FIREBASE
  // Future<void> uploadImageToFirebase(
  //   File image,
  //   UserModel saveUser,
  // ) async {
  //   // LOADING
  //   _isLoading = true;
  //   notifyListeners();

  //   // CREATING UNIQIE IDS
  //   final newId = DateTime.now().millisecondsSinceEpoch;

  //   // CREATING VARIABLES
  //   firebase_storage.Reference ref =
  //       firebase_storage.FirebaseStorage.instance.ref("/users/$newId");

  //   // ADDING THE IMAGE IN FIREBASE STORAGE
  //   firebase_storage.UploadTask uploadTask = ref.putFile(image);

  //   try {
  //     if (nameController.text != "" ||
  //         phoneController.text != "" ||
  //         dobController.text != "") {
  //       if (nameController.text != "") {
  //         saveUser.name = nameController.text;
  //       }
  //       if (phoneController.text != "") {
  //         saveUser.phone = phoneController.text;
  //       }
  //       if (dobController.text != "") {
  //         saveUser.dob = dobController.text;
  //       }
  //     }

  //     // WAITING UNTIL IT'S COMPLETE
  //     await uploadTask.whenComplete(() async {
  //       var newUrl = await ref.getDownloadURL();
  //       saveUser.profile = newUrl;

  //       // ADD THE REFERENCES
  //       await FirebaseFirestore.instance
  //           .collection('users')
  //           .doc(user!.uid)
  //           .update(saveUser.toMap());

  //       // TOAST FOR CARD UPLOAD
  //       Utils.showToast(
  //         message: 'Profile Updated',
  //         bgColor: Colors.green,
  //         textColor: Colors.white,
  //       );
  //     });
  //   } catch (e) {
  //     debugPrint('Error uploading image: $e');
  //     // TOAST IF NO CARD UPLOAD
  //     Utils.showToast(
  //       message: 'Error uploading image',
  //       bgColor: Colors.red,
  //       textColor: Colors.white,
  //     );
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> uploadImageToFirebase(
    File image,
    UserModel saveUser,
  ) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      debugPrint('User is not logged in.');
      Utils.showToast(
        message: 'You need to log in first',
        bgColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    // LOADING
    _isLoading = true;
    notifyListeners();

    // CREATING UNIQUE IDS
    final newId = DateTime.now().millisecondsSinceEpoch;

    // CREATING VARIABLES
    firebase_storage.Reference ref =
        firebase_storage.FirebaseStorage.instance.ref("/users/$newId");

    // ADDING THE IMAGE IN FIREBASE STORAGE
    firebase_storage.UploadTask uploadTask = ref.putFile(image);

    try {
      if (nameController.text.isNotEmpty ||
          phoneController.text.isNotEmpty ||
          dobController.text.isNotEmpty) {
        if (nameController.text.isNotEmpty) {
          saveUser.name = nameController.text;
        }
        if (phoneController.text.isNotEmpty) {
          saveUser.phone = phoneController.text;
        }
        if (dobController.text.isNotEmpty) {
          saveUser.dob = dobController.text;
        }
      }

      // WAITING UNTIL IT'S COMPLETE
      await uploadTask.whenComplete(() async {
        var newUrl = await ref.getDownloadURL();
        saveUser.profile = newUrl;

        // ADD THE REFERENCES
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .update(saveUser.toMap());

        // TOAST FOR CARD UPLOAD
        Utils.showToast(
          message: 'Profile Updated',
          bgColor: Colors.green,
          textColor: Colors.white,
        );
      });
    } catch (e) {
      debugPrint('Error uploading image: $e');
      // TOAST IF NO CARD UPLOAD
      Utils.showToast(
        message: 'Error uploading image',
        bgColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // UPLOAD IMAGE TO FIREBASE
  Future<void> updateUserProfile(
    UserModel saveUser,
  ) async {
    // LOADING
    _isLoading = true;
    notifyListeners();

    try {
      if (nameController.text != "" ||
          phoneController.text != "" ||
          locationController.text != "" ||
          zipCodeController.text != "" ||
          dobController.text != "") {
        if (nameController.text != "") {
          saveUser.name = nameController.text;
          nameController.clear();
        }
        if (phoneController.text != "") {
          saveUser.phone = phoneController.text;
          phoneController.clear();
        }
        if (dobController.text != "") {
          saveUser.dob = dobController.text;
          dobController.clear();
        }
        if (locationController.text != "") {
          saveUser.location = locationController.text;
          locationController.clear();
        }
        if (zipCodeController.text != "") {
          saveUser.zipcode = int.parse(zipCodeController.text);
        }
      }

      // ADD THE REFERENCES
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .update(saveUser.toMap());

      // TOAST FOR CARD UPLOAD
      Utils.showToast(
        message: 'Profile Updated',
        bgColor: Colors.green,
        textColor: Colors.white,
      );
    } catch (e) {
      debugPrint('Error uploading image: $e');
      // TOAST IF NO CARD UPLOAD
      Utils.showToast(
        message: 'Error uploading image',
        bgColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setImage(File image) {
    _image = image;
    notifyListeners();
  }

  // GET IMAGE FROM LOCAL STORAGE [GALLERY]
  Future<File?> getImageFromGallery() async {
    // PICK FILE
    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 60);

    if (pickedFile != null) {
      setImage(File(pickedFile.path));

      return File(pickedFile.path);
    } else {
      debugPrint("No image picked");
      return null;
    }
  }
}
