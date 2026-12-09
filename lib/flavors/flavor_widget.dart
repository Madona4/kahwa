
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/features/Coffees/presentation/view/coffees_view.dart';
import 'package:kahwa/features/orders/presentation/view/order_view.dart';
import 'package:kahwa/features/splash/presentation/view/splash_view.dart';

import '../core/di.dart';
import '../features/authentication/presentation/view/sign_in_pages.dart';
import '../features/categories/presentation/view/categories_view.dart';
import '../features/orders/presentation/manager/order_cubit.dart';
import '../features/orders/presentation/view/owner_orders_view.dart';

class FlavorWidget extends StatefulWidget {
  const FlavorWidget({super.key, required this.currentFlavor});
  final AppFlavors currentFlavor;

  @override
  State<FlavorWidget> createState() => _FlavorWidgetState();
}

class _FlavorWidgetState extends State<FlavorWidget> {
  bool _splash = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 3600), () {
      if (mounted) setState(() => _splash = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      home: _splash
          ? const SplashView()
          : (widget.currentFlavor == AppFlavors.owner
          ? OwnerOrdersView()
          : SignInPages()),
      debugShowCheckedModeBanner: false,
    );
  }
}

enum AppFlavors{
  user,
  owner
}
