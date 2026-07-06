
part of '../view.dart';
class _AddContactHeader extends StatelessWidget {
  const _AddContactHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = HomeCubit.of(context);
    return Row(
      spacing: 8,
      crossAxisAlignment: .center,
      children: [
        if (cubit.image == null)
          InkWell(
            onTap: () async {
              final result = await AppImagePicker.pick(maxImages: 1);
              cubit.onImageChanged(result.image);
            },
            child: Container(
              padding: .symmetric(vertical: 10, horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                color: AppColors.darkBlue,
                border: Border.all(color: AppColors.gold),
              ),
              child: Lottie.asset(
                Assets.images.lottie.imagePicker,
                width: 124,
                height: 124,
              ),
            ),
          ),
        if (cubit.image != null)
          Container(
            padding: .symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              color: AppColors.darkBlue,
              border: Border.all(color: AppColors.gold),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.file(
                    cubit.image!,
                    height: 124,
                    width: 124,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: InkWell(
                    onTap: () async {
                      final result = await AppImagePicker.pick(maxImages: 1);
                      cubit.onImageChanged(result.image);
                    },
                    child: Container(
                      padding: .all(4),
                      decoration: BoxDecoration(
                        shape: .circle,
                        color: AppColors.darkBlue,
                        border: Border.all(color: AppColors.gold),
                      ),
                      child: const Icon(Icons.refresh, color: AppColors.gold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                cubit.nameController.text.isEmpty
                    ? 'User Name'
                    : cubit.nameController.text,
                style: TextStyle(
                  color: AppColors.gold,
                  fontSize: 16,
                  fontWeight: .w500,
                ),
              ),
              Divider(color: AppColors.gold, thickness: 1, height: 32),
              Text(
                cubit.emailController.text.isEmpty
                    ? 'example@email.com'
                    : cubit.emailController.text,
                style: TextStyle(
                  color: AppColors.gold,
                  fontSize: 16,
                  fontWeight: .w500,
                ),
              ),
              Divider(color: AppColors.gold, thickness: 1, height: 32),
              Text(
                cubit.phoneController.text.isEmpty
                    ? '+20000000000'
                    : '+2${cubit.phoneController.text}',
                style: TextStyle(
                  color: AppColors.gold,
                  fontSize: 16,
                  fontWeight: .w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
