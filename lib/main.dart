import 'package:ecoshid/ecoshid.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

import 'core/di/dependency_injection.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory:  HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  await ScreenUtil.ensureScreenSize();
    await SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp]
  );
  setupGetIt();
  runApp(const Ecoshid());
}



