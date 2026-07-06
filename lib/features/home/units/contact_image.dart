part of '../view.dart';
class _ContactImage extends StatelessWidget {
  const _ContactImage({required this.contact});

  final Contact contact;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.file(contact.image, fit: BoxFit.cover),
        Positioned(left: 8, bottom: 8, child: _NameChip(name: contact.name)),
      ],
    );
  }
}
