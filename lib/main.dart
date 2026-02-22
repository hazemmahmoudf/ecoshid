import 'package:ecoshid/ecoshid.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/di/dependency_injection.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
    await SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp]
  );
  setupGetIt();
  runApp(const Ecoshid());
}



