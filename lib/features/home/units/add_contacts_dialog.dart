part of '../view.dart';

class _AddContactDialog extends StatelessWidget {
  const _AddContactDialog({super.key, required this.cubit});

  final HomeCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
          return SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: .symmetric(vertical: 18, horizontal: 10),
              child: Form(
                key: cubit.formKey,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height - 260,
                  ),
                  child: Column(
                    spacing: 12,
                    mainAxisSize: .min,
                    crossAxisAlignment: .stretch,
                    children: [
                      _AddContactHeader(),
                      if (cubit.imageIsSelecting)
                        Text(
                          'Image is Required',
                          style: TextStyle(color: AppColors.red),
                        ),
                      AppTextField(
                        hintText: 'Enter User Name ',
                        controller: cubit.nameController,
                        onChanged: cubit.onChanged,
                        validator: AppValidators.validateName,
                      ),
                      AppTextField(
                        controller: cubit.emailController,
                        onChanged: cubit.onChanged,
                        hintText: 'Enter User Email',
                        validator: AppValidators.validateEmail,
                      ),
                      AppTextField(
                        controller: cubit.phoneController,
                        hintText: 'Enter User Phone',
                        onChanged: cubit.onChanged,
                        validator: AppValidators.validatePhone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        keyboardType: TextInputType.number,
                      ),
                      _AddContactDialogButton(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


