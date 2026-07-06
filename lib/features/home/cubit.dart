import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../../core/models/contact.dart';

part 'states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInit(contacts: []));

  static HomeCubit of(BuildContext context) => BlocProvider.of(context);

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  List<Contact> _contacts = [];
  File? image;
  bool imageIsSelecting = false;

  void onChanged(String _) {
    _emit(HomeInit(contacts: _contacts));
  }


  void onImageChanged(File? image) {
    if (image == null) return;
    this.image = image;
    imageIsSelecting = false;
    _emit(HomeAddingContact());
  }

  bool addContact() {
    _emit(HomeLoading());
    formKey.currentState?.save();

    if (!formKey.currentState!.validate() || image == null) {
      imageIsSelecting = image == null;
      _emit(HomeInit(contacts: _contacts));
      return false;
    }

    _contacts.add(
      Contact(
        name: nameController.text,
        phone: phoneController.text,
        email: emailController.text,
        image: image!,
      ),
    );
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    imageIsSelecting = false;
    _emit(HomeInit(contacts: _contacts));
    return true;
  }

  void deleteLastContact() {
    _contacts.removeLast();
    _emit(HomeInit(contacts: _contacts));
  }

  void deleteContact(int id) {
    _contacts.removeWhere((contact) => contact.id == id);
    _emit(HomeInit(contacts: _contacts));
  }

  void clearForm() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    image = null;
    imageIsSelecting = false;
    formKey.currentState?.reset();
    _emit(HomeInit(contacts: _contacts));
  }

  bool get isStateLoading {
    return state is HomeLoading;
  }

  void _emit(HomeStates state) {
    if (!isClosed) {
      emit(state);
    }
  }
}
