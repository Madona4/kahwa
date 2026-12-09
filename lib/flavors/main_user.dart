import 'package:flutter/cupertino.dart';
import 'package:kahwa/flavors/flavor_widget.dart';
import 'package:firebase_core/firebase_core.dart';
import '../core/di.dart';
import '../firebase_options.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/di.dart';
import '../features/orders/presentation/manager/order_cubit.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('menu');



  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  setupDi();


  runApp(FlavorWidget(currentFlavor: AppFlavors.user));

}