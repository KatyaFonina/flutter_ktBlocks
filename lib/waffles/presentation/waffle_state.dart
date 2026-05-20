import '../domain/waffle_entity.dart';

abstract class WaffleState {}
class WaffleInitial extends WaffleState {}
class WaffleLoading extends WaffleState {}
class WaffleLoaded extends WaffleState {
  final List<WaffleEntity> waffles;
  WaffleLoaded(this.waffles);
}
class WaffleError extends WaffleState {
  final String message;
  WaffleError(this.message);
}