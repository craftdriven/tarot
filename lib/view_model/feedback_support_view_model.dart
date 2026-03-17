import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FeedbackAndSupportViewModel extends ChangeNotifier {
  String _selectedOption = 'support';

  // IMAGE PICKER FROM LOCAL STORAGE
  final picker = ImagePicker();

  File? _image;

  File? get image => _image;

  // LOADING PRIVATE
  final bool _isLoading = false;

  // GETTER LOADING
  bool get isLoading => _isLoading;

  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _infoController;
  late TextEditingController _issueController;
  late TextEditingController _suggestionController;

  String get selectedOption => _selectedOption;

  TextEditingController get phoneController => _phoneController;
  TextEditingController get emailController => _emailController;
  TextEditingController get infoController => _infoController;
  TextEditingController get issueController => _issueController;
  TextEditingController get suggestionController => _suggestionController;

  FeedbackAndSupportViewModel() {
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _infoController = TextEditingController();
    _issueController = TextEditingController();
    _suggestionController = TextEditingController();
  }

  void setSelectedGender(String gender) {
    _selectedOption = gender;
    notifyListeners();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _infoController.dispose();
    _issueController.dispose();
    _suggestionController.dispose();
    super.dispose();
  }
}
