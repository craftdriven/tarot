import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:tarrot/models/user_model.dart';

import '../../../../resources/constants/colors.dart';
import '../../../../resources/constants/sizes.dart';
import '../../../../resources/constants/style.dart';
import '../../../../view_model/edit_profile_view_model.dart';
import '../../../../widgets/custom_textform_field.dart';

class EditProfileForm extends StatelessWidget {
  final UserModel user;

  const EditProfileForm({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name Text Form Field
          const Text("Name", style: TarotStyle.textTarot),
          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Name TextFormField
          Consumer<EditProfileViewModel>(
            builder: (context, value, child) {
              return CustomTextFormField(
                labelText: user.name.toString(),
                keyboardType: TextInputType.name,
                textEditingController: value.nameController,
                prefixIcon: Iconsax.user,
                hintText: user.name.toString(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              );
            },
          ),

          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Name Text Form Field
          const Text("Phone", style: TarotStyle.textTarot),
          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Name TextFormField
          Consumer<EditProfileViewModel>(
            builder: (context, value, child) {
              return CustomTextFormField(
                labelText: user.phone.toString(),
                keyboardType: TextInputType.number,
                textEditingController: value.phoneController,
                prefixIcon: Iconsax.call,
                hintText: user.phone.toString(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Phone Number';
                  }
                  return null;
                },
              );
            },
          ),

          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Name Text Form Field
          const Text("Email", style: TarotStyle.textTarot),
          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Name TextFormField
          Consumer<EditProfileViewModel>(
            builder: (context, value, child) {
              return CustomTextFormField(
                labelText: user.email == null ? "" : user.email.toString(),
                keyboardType: TextInputType.emailAddress,
                textEditingController: value.emailController,
                enableChanginig: false,
                prefixIcon: Iconsax.message,
                hintText: user.email == null ? "" : user.email.toString(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Email';
                  }
                  return null;
                },
              );
            },
          ),

          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Name Text Form Field
          const Text("Date of Birth", style: TarotStyle.textTarot),
          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Date of Birth TextFormField
          Consumer<EditProfileViewModel>(
            builder: (context, value, child) {
              return CustomTextFormField(
                labelText: user.dob.toString(),
                keyboardType: TextInputType.datetime,
                textEditingController: value.dobController,
                prefixIcon: Iconsax.calendar,
                hintText: user.dob.toString(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your DOB';
                  }
                  return null;
                },
              );
            },
          ),

          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Gender Widget
          Consumer<EditProfileViewModel>(
            builder: (context, genderViewModel, child) {
              return Row(
                children: [
                  const Text("Gender", style: TarotStyle.textTarot),
                  Radio(
                    value: 'male',
                    groupValue: genderViewModel.selectedGender,
                    activeColor: TarotColors.white,
                    onChanged: (value) {
                      genderViewModel.setSelectedGender(value.toString());
                    },
                  ),
                  const Text('Male', style: TarotStyle.textTarot),
                  Radio(
                    value: 'female',
                    activeColor: TarotColors.white,
                    groupValue: genderViewModel.selectedGender,
                    onChanged: (value) {
                      genderViewModel.setSelectedGender(value.toString());
                    },
                  ),
                  const Text('Female', style: TarotStyle.textTarot),
                ],
              );
            },
          ),

          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Location Text Form Field
          const Text("Location", style: TarotStyle.textTarot),
          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Name TextFormField
          Consumer<EditProfileViewModel>(
            builder: (context, value, child) {
              return CustomTextFormField(
                labelText: user.location == null
                    ? 'Location'
                    : user.location.toString(),
                textEditingController: value.locationController,
                prefixIcon: Iconsax.location,
                hintText: user.location == null
                    ? 'Location'
                    : user.location.toString(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Location';
                  }
                  return null;
                },
              );
            },
          ),

          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Zip Code Text Form Field
          const Text("Zip Code", style: TarotStyle.textTarot),
          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // Zip Code TextFormField
          Consumer<EditProfileViewModel>(
            builder: (context, value, child) {
              return CustomTextFormField(
                labelText:
                    user.zipcode == null ? 'Zip Code' : user.zipcode.toString(),
                keyboardType: TextInputType.number,
                textEditingController: value.zipCodeController,
                prefixIcon: Iconsax.calendar,
                hintText:
                    user.zipcode == null ? 'Zip Code' : user.zipcode.toString(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Zip Code';
                  }
                  return null;
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
