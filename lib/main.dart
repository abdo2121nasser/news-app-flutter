import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:p_132/core/services/dio_helper_service.dart';

import 'app_root.dart';
import 'core/services/bloc_opserver.dart';

Future<void> main() async {
  Bloc.observer = MyBlocObserver();
  DioHelperService.init();

  runApp(MyApp());
}
