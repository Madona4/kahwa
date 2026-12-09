part of 'order_cubit.dart';

@immutable
sealed class OrderState {}

final class OrderInitial extends OrderState {}
final class OrderLoading extends OrderState {}
final class OrderSuccess extends OrderState {
  final List<OrderEntity> data;
  OrderSuccess({ required this.data});
}
final class OrderFailure extends OrderState {
  final String errMessage;
  OrderFailure({ required this.errMessage});
}
