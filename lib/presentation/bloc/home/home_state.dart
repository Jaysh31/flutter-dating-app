import 'package:equatable/equatable.dart';
import '../../../domain/entities/user_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.profiles,
    required this.history,
    this.isRefreshing = false,
  });

  /// Remaining profiles, top of stack = last item (so we pop from the end).
  final List<UserEntity> profiles;

  /// Swiped-away profiles kept so "undo" can restore the last one.
  final List<UserEntity> history;
  final bool isRefreshing;

  HomeLoaded copyWith({
    List<UserEntity>? profiles,
    List<UserEntity>? history,
    bool? isRefreshing,
  }) {
    return HomeLoaded(
      profiles: profiles ?? this.profiles,
      history: history ?? this.history,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }

  @override
  List<Object?> get props => [profiles, history, isRefreshing];
}

class HomeError extends HomeState {
  const HomeError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
