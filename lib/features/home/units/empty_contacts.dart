part of '../view.dart';
class _EmptyContacts extends StatelessWidget {
  const _EmptyContacts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .stretch,
      spacing: 16,
      children: [
        Lottie.asset(Assets.images.lottie.emptyList),
        Text(
          'There is No Contacts Added Here',
          textAlign: .center,
          style: TextStyle(
            color: AppColors.gold,
            fontSize: 20,
            fontWeight: .w500,
          ),
        ),
      ],
    );
  }
}