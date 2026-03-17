import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../widgets/custom_textform_field.dart';

class CreateProfileFormFields extends StatelessWidget {
  const CreateProfileFormFields({
    super.key,
    required this.nameController,
    required this.bodController,
    required this.genderController,
    required this.phoneController,
  });

  final TextEditingController nameController;
  final TextEditingController bodController;
  final TextEditingController genderController;
  final TextEditingController phoneController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Name
        CustomTextFormField(
          labelText: 'Name',
          prefixIcon: Iconsax.user,
          textEditingController: nameController,
          hintText: 'Name',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter name';
            }
            return null;
          },
        ),

        // Sizedbox
        const SizedBox(height: 10),

        // Birth Day
        CustomTextFormField(
          labelText: 'Birth Day',
          prefixIcon: Iconsax.calendar,
          keyboardType: TextInputType.datetime,
          textEditingController: bodController,
          hintText: 'Birth Day',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter birth day';
            }
            return null;
          },
        ),

        // Sizedbox
        const SizedBox(height: 10),

        // Gender
        CustomTextFormField(
          labelText: 'Gender',
          prefixIcon: Iconsax.user_add,
          textEditingController: genderController,
          hintText: 'Gender',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your gender';
            }
            return null;
          },
        ),

        // Sizedbox
        const SizedBox(height: 10),

        // Phone
        CustomTextFormField(
          labelText: 'Phone',
          prefixIcon: Iconsax.call,
          keyboardType: TextInputType.number,
          textEditingController: phoneController,
          hintText: 'Phone',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your Phone Number';
            }
            return null;
          },
        ),
      ],
    );
  }
}
