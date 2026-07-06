part of '../view.dart';
class _ContactItem extends StatelessWidget {
  const _ContactItem({super.key, required this.contact});

  final Contact contact;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _ContactImage(contact: contact)),
          _ContactInfo(contact: contact),
        ],
      ),
    );
  }
}
