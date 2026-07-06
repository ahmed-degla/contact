part of 'cubit.dart';

abstract class HomeStates {}

class HomeInit extends HomeStates {
  List<Contact> contacts;

  HomeInit({required this.contacts});
}
class HomeAddingContact extends HomeStates {
  
}

class HomeLoading extends HomeStates {}
