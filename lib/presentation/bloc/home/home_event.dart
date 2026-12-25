import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => [];
}

class HomeFetchProfilesRequested extends HomeEvent {
  const HomeFetchProfilesRequested();
}

class HomeRefreshRequested extends HomeEvent {
  const HomeRefreshRequested();
}      

class HomeProfileSwiped extends HomeEvent {
  const HomeProfileSwiped(this.userId, this.liked);
  final String userId;
  final bool liked;
  @override
  List<Object?> get props => [userId, liked];
}

class HomeUndoRequested extends HomeEvent {
  const HomeUndoRequested();
}
