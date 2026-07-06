part of '../view.dart';
class _ContactInfo extends StatelessWidget {
  const _ContactInfo({required this.contact});

  final Contact contact;

  @override
  Widget build(BuildContext context) {
    final cubit = HomeCubit.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Column(
        children: [
          _InfoRow(
            icon: Assets.images.png.email.image(width: 20, height: 20),
            text: contact.email,
          ),
          const SizedBox(height: 12),
          _InfoRow(
            icon: Assets.images.png.phone.image(width: 20, height: 20),
            text: contact.phone,
          ),
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(AppColors.red),
              foregroundColor: WidgetStatePropertyAll(AppColors.white),

              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            onPressed: () {
              cubit.deleteContact(contact.id);
            },
            child: Row(
              children: [
                Assets.images.png.delete.image(width: 12, height: 12),
                const SizedBox(width: 8),
                const Text(
                  'Delete',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}
