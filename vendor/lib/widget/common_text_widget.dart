import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: must_be_immutable
class PhoneNumberForm extends StatelessWidget {
  TextEditingController controller;

  PhoneNumberForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: TextFormField(
        maxLength: 10,
        keyboardType: TextInputType.phone,
        controller: controller,
        decoration: const InputDecoration(
          hintText: 'Phone number',
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
        ),
        onChanged: (value) {},
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a phone number';
          }
          if (value.length > 10) {
            return 'Cannot have more then 10';
          }

          // Additional validation logic using intl_phone_field package
          String phoneNumber = value;
          if (!RegExp(r'^\+?\d{8,15}$').hasMatch(phoneNumber)) {
            return 'Invalid phone number';
          }

          return null; // Return null if the input is valid
        },
      ),
    );
  }
}

class CommonFormField extends StatelessWidget {
  final String label;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final TextEditingController controller;
  final IconData icon;

  // ignore: prefer_const_constructors_in_immutables
  CommonFormField(
      {super.key,
      required this.label,
      required this.keyboardType,
      required this.validator,
      required this.controller,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: Icon(
            icon,
            size: 24,
          ),
          hintText: label,
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          focusedErrorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
        ),
        keyboardType: keyboardType,
        validator: validator,
      ),
    );
  }
}

class CommonPasswordField extends StatelessWidget {
  final String label;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final TextEditingController controller;
  final IconData icon;

  // ignore: prefer_const_constructors_in_immutables
  CommonPasswordField(
      {super.key,
      required this.label,
      required this.keyboardType,
      required this.validator,
      required this.controller,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: Icon(
            icon,
            size: 24,
          ),
          hintText: label,
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          focusedErrorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
        ),
        keyboardType: keyboardType,
        validator: validator,
      ),
    );
  }
}

class CommonFormFieldWithOutIcon extends StatelessWidget {
  final String label;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final TextEditingController controller;
  final List<TextInputFormatter>? inputFormatter;
  final int? maxLine;
  // ignore: prefer_const_constructors_in_immutables
  CommonFormFieldWithOutIcon(
      {super.key,
      required this.label,
      required this.keyboardType,
      required this.validator,
      required this.controller,
      this.maxLine,
      this.inputFormatter});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: TextFormField(
        controller: controller,
        maxLines: maxLine,
        inputFormatters: inputFormatter,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: const TextStyle(
            color: Color(0xFF999999),
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          focusedErrorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
        ),
        keyboardType: keyboardType,
        validator: validator,
      ),
    );
  }
}

// this is edit profile form
class EditProfileForm extends StatelessWidget {
  final String label;

  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final TextEditingController controller;
  final int maxLine;

  // ignore: prefer_const_constructors_in_immutables
  EditProfileForm({
    super.key,
    required this.label,
    required this.keyboardType,
    required this.validator,
    required this.controller,
    required this.maxLine,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(
        color: Color(0xFF046961),
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
          hintText: label,
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xff999999), width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          focusedErrorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(8))),
          border: InputBorder.none),
      keyboardType: keyboardType,
      validator: validator,
      maxLines: maxLine,
    );
  }
}
