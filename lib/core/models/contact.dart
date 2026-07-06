import 'dart:io';

import 'package:flutter/material.dart';

class Contact {
  static int _id = 0;

  final int id;
  final String name;
  final String phone;
  final String email;
  final File image;

  Contact({
    required this.name,
    required this.phone,
    required this.email,
    required this.image,
  }) : id = _id++;
}
