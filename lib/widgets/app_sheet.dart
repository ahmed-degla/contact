import 'package:contact/core/routing/app_routing.dart';
import 'package:flutter/material.dart';

import '../core/app_colors/app_colors.dart';

class AppSheet extends StatelessWidget {
  const AppSheet({
    super.key,
    required this.builder,
    this.backgroundColor,
    required this.enableDrag,
    required this.showDragHandle,
  });

  final WidgetBuilder builder;
  final Color? backgroundColor;
  final bool enableDrag;
  final bool showDragHandle;

  static Future<T?> show<T>({
    required WidgetBuilder builder,
    bool isDismissible = true,
    bool enableDrag = true,
    Color? backgroundColor,
    bool showDragHandle = false,
    VoidCallback? onClosed,
    
  })async {
    
final result =  await showModalBottomSheet<T>(
      context: AppRouter.instance.navigatorKey.currentContext!,
      isScrollControlled: true,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: Colors.transparent,
      showDragHandle: showDragHandle,
      

      builder: (context) {
        return AppSheet(
          builder: builder,
          backgroundColor: backgroundColor,
          enableDrag: enableDrag,
          showDragHandle: showDragHandle,
        );
      },
    );

    onClosed?.call();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.darkBlue,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: builder(context),
    );
  }
}
