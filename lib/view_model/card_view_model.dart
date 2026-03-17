import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tarrot/models/cards_model.dart';

import '/utils/utils.dart';

class CardViewModel extends ChangeNotifier {
  // IMAGE PICKER FROM LOCAL STORAGE
  final picker = ImagePicker();

  File? _image;

  File? get image => _image;

  // LOADING PRIVATE
  bool _isLoading = false;

  // GETTER LOADING
  bool get isLoading => _isLoading;

  // UPLOAD IMAGE TO FIREBASE
  Future<void> uploadImageToFirebase(
    File image,
    String title,
    String description,
  ) async {
    // LOADING
    _isLoading = true;
    notifyListeners();

    // CREATING UNIQIE IDS
    final newId = DateTime.now().millisecondsSinceEpoch;

    // CREATING VARIABLES
    firebase_storage.Reference ref =
        firebase_storage.FirebaseStorage.instance.ref("/cards/$newId");

    // ADDING THE IMAGE IN FIREBASE STORAGE
    firebase_storage.UploadTask uploadTask = ref.putFile(image);

    try {
      // WAITING UNTIL IT'S COMPLETE
      await uploadTask.whenComplete(() async {
        var newUrl = await ref.getDownloadURL();

        // ADD THE REFERENCES
        await FirebaseFirestore.instance
            .collection('cards')
            .doc(newId.toString())
            .set(
          {
            "id": newId,
            "url": newUrl,
            "title": title,
            "description": description,
            "Timestamp": DateTime.now().toString(),
          },
        );

        // TOAST FOR CARD UPLOAD
        Utils.showToast(
          message: 'Card Uploaded',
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
  Future<void> updateCards(CardsModel card) async {
    try {
      // ADD THE REFERENCES
      await FirebaseFirestore.instance
          .collection('cards')
          .doc(card.id.toString())
          .update(card.toMap())
          .then((value) => // TOAST FOR CARD UPLOAD
              Utils.showToast(
                message: 'Card Updated',
                bgColor: Colors.green,
                textColor: Colors.white,
              ));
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
