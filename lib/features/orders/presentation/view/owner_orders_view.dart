import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/features/categories/presentation/view/owner_categories_view.dart';
import 'package:kahwa/features/orders/domain/entities/order_entity.dart';
import 'package:kahwa/features/orders/presentation/manager/order_cubit.dart';
import 'package:kahwa/features/orders/presentation/view/widget/order_status.dart';
import '../../../../core/di.dart';
import '../../../Coffees/presentation/view/coffees_view.dart';
class OwnerOrdersView extends StatefulWidget {
  const OwnerOrdersView({super.key});
  @override
  State<OwnerOrdersView> createState() => _OwnerOrdersViewState();
}
class _OwnerOrdersViewState extends State<OwnerOrdersView> {
  @override
  void initState() {
    super.initState();
    getIt<OrderCubit>().getOrder();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/images.png'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Color(0xB3F5ECE0), BlendMode.srcOver),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, centerTitle: true,
          title: const Text('Orders', style: TextStyle(color: Color(0xff302017), fontSize: 24, fontWeight: FontWeight.bold,),),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OwnerCategoriesView()),
                );
              },
              icon: const Icon(Icons.category_outlined),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CoffeesView(isOwner: true)),
                );
              },
              icon: const Icon(Icons.coffee_outlined),
            ),
          ],
        ),
        body: BlocBuilder<OrderCubit, OrderState>(
          bloc: getIt<OrderCubit>(),
          builder: (context, state) {
            if (state is OrderFailure) {
              return Center(child: Text(state.errMessage));
            }

            if (state is! OrderSuccess) {
              return const Center(child: CircularProgressIndicator());
            }
            final orders = state.data;
            if (orders.isEmpty) {
              return const Center(
                child: Text('No orders yet',
                    style: TextStyle(fontSize: 16, color: Colors.black54)),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final coffee = orders[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.brown.withOpacity(0.15),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: OrderStatus(coffee: coffee),
                );
              },
            );
          },
        ),
      ),
    );
  }
}


