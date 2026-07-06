import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../core/app_colors/app_colors.dart';
import '../../core/models/contact.dart';
import '../../core/utils/app_validator.dart';
import '../../gen/assets.gen.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/image_picker.dart';
import 'cubit.dart';

part 'units/add_contacts_dialog.dart';

part 'units/add_contact_button.dart';

part 'units/add_contact_header.dart';

part 'units/empty_contacts.dart';

part 'units/delete_last_contact_fab.dart';

part 'units/add_contact_fab.dart';

part 'units/contacts_list.dart';

part 'units/contact_item.dart';

part 'units/contact_image.dart';

part 'units/name_chip.dart';

part 'units/contact_info.dart';

part 'units/info_row.dart';

@RoutePage()
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
          title: Assets.images.png.log.image(height: 40, width: 118),
        ),
        body: BlocBuilder<HomeCubit, HomeStates>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.gold),
              );
            }
            if (state is HomeInit && state.contacts.isEmpty) {
              return _EmptyContacts();
            }
            if (state is HomeAddingContact) {
              return _EmptyContacts();
            }

            return _ContactsList(contacts: (state as HomeInit).contacts);
          },
        ),
        floatingActionButton: BlocBuilder<HomeCubit, HomeStates>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: .end,
              crossAxisAlignment: .end,
              spacing: 16,
              children: [
                if (state is HomeInit && state.contacts.isNotEmpty)
                  _DeleteLastContactFAB(),
                if (state is HomeInit && state.contacts.length <= 5)
                  _AddContactFAB(),
              ],
            );
          },
        ),
      ),
    );
  }
}
