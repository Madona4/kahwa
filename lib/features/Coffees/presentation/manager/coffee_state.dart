part of 'coffee_cubit.dart';

@immutable
sealed class CoffeeState {}

final class CoffeeInitial extends CoffeeState {}
final class CoffeeLoading extends CoffeeState {}
final class CoffeeSuccess extends CoffeeState {
  final List<CoffeeEntity> data;
  CoffeeSuccess({ required this.data});
}
final class CoffeeFailure extends CoffeeState {
  final String errMessage;
  CoffeeFailure({required this.errMessage});
}

