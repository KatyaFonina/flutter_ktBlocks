import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/get_waffles.dart';
import 'waffle_event.dart';
import 'waffle_state.dart';

class WaffleBloc extends Bloc<WaffleEvent, WaffleState> {
  final GetWafflesUseCase getWaffles;

  WaffleBloc({required this.getWaffles}) : super(WaffleInitial()) {
    on<LoadWaffles>(_onLoadWaffles);
  }

  Future<void> _onLoadWaffles(LoadWaffles event, Emitter<WaffleState> emit) async {
    emit(WaffleLoading());
    try {
      final waffles = await getWaffles();
      emit(WaffleLoaded(waffles));
    } catch (e) {
      emit(WaffleError('Не удалось загрузить вафли: $e'));
    }
  }
}