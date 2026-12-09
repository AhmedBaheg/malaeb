import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_dimensions.dart';

/// Wraps the root application with ScreenUtil responsive configuration.
class ScreenUtilConfig extends StatelessWidget {
  const ScreenUtilConfig({super.key, required this.builder});

  final Widget Function(BuildContext context) builder;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: AppDimensions.designSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) => builder(context),
    );
  }
}

