import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/network_exceptions.dart';
import '../../../domain/usecases/get_users_usecase.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._getUsersUseCase) : super(const HomeInitial()) {
    on<HomeFetchProfilesRequested>(_onFetchRequested);
    on<HomeRefreshRequested>(_onRefreshRequested);
    on<HomeProfileSwiped>(_onProfileSwiped);
    on<HomeUndoRequested>(_onUndoRequested);
  }

  final GetUsersUseCase _getUsersUseCase;

  Future<void> _onFetchRequested(
    HomeFetchProfilesRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    await _loadProfiles(emit);
  }

  Future<void> _onRefreshRequested(
    HomeRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    final current = state;
    if (current is HomeLoaded) {
      emit(current.copyWith(isRefreshing: true));
    }
    await _loadProfiles(emit);
  }

  Future<void> _loadProfiles(Emitter<HomeState> emit) async {
    try {
      final users = await _getUsersUseCase(results: 20);
      // Reverse so index 0 is at the bottom and the last item renders
      // on top of the stack (List.last = front card).
      emit(HomeLoaded(profiles: users.reversed.toList(), history: const []));
    } on AppException catch (e) {
      emit(HomeError(e.message));
    } catch (_) {
      emit(const HomeError('Something went wrong. Please try again.'));
    }
  }

  void _onProfileSwiped(HomeProfileSwiped event, Emitter<HomeState> emit) {
    final current = state;
    if (current is! HomeLoaded || current.profiles.isEmpty) return;
    final updated = List.of(current.profiles);
    final swiped = updated.removeLast();
    final history = List.of(current.history)..add(swiped);
    emit(current.copyWith(profiles: updated, history: history));
  }

  void _onUndoRequested(HomeUndoRequested event, Emitter<HomeState> emit) {
    final current = state;
    if (current is! HomeLoaded || current.history.isEmpty) return;
    final history = List.of(current.history);
    final restored = history.removeLast();
    final profiles = List.of(current.profiles)..add(restored);
    emit(current.copyWith(profiles: profiles, history: history));
  }
}
