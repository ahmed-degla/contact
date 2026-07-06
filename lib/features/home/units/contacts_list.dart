part of '../view.dart';

class _ContactsList extends StatelessWidget {
  const _ContactsList({super.key, required this.contacts});

  final List<Contact> contacts;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: .symmetric(vertical: 16, horizontal: 16),
      itemCount: contacts.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 16 / 24,
      ),
      itemBuilder: (context, index) {
        return _ContactItem(contact: contacts[index]);
      },
    );
  }
}





