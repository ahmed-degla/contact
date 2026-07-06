part of '../view.dart';
class _AddContactDialogButton extends StatelessWidget {
  const _AddContactDialogButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = HomeCubit.of(context);

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.darkBlue,
        padding: .symmetric(vertical: 18, horizontal: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: () {
        final result = cubit.addContact();
        if (result) {
          FocusManager.instance.primaryFocus?.unfocus();
          cubit.clearForm();
          context.pop();
        }
      },
      child: Text(
        'Enter User',
        style: TextStyle(fontSize: 20, fontWeight: .w400),
      ),
    );
  }
}
