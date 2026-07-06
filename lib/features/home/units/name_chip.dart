part of '../view.dart';
class _NameChip extends StatelessWidget {
  const _NameChip({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(name, style: const TextStyle(color: AppColors.darkBlue)),
    );
  }
}
