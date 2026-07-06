part of '../view.dart';
class _DeleteLastContactFAB extends StatelessWidget {
  const _DeleteLastContactFAB({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = HomeCubit.of(context);
    return FloatingActionButton(
      backgroundColor: AppColors.red,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      onPressed: () {
        cubit.deleteLastContact();
      },
      child: Assets.images.png.delete.image(width: 24, height: 24),
    );
  }
}
