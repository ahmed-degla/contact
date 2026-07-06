part of '../view.dart';
class _AddContactFAB extends StatelessWidget {
  const _AddContactFAB({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = HomeCubit.of(context);
    return FloatingActionButton(
      backgroundColor: AppColors.gold,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      onPressed: () async {
        await AppSheet.show(
          onClosed: () {
            cubit.clearForm();
          },
          builder: (context) {
            return _AddContactDialog(cubit: cubit);
          },
        );
      },
      child: Assets.images.png.add.image(width: 24, height: 24),
    );
  }
}
