import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dating_app/domain/entities/user_entity.dart';
import 'package:dating_app/domain/usecases/get_users_usecase.dart';
import 'package:dating_app/domain/repositories/user_repository.dart';
import 'package:dating_app/presentation/bloc/home/home_bloc.dart';
import 'package:dating_app/presentation/bloc/home/home_event.dart';
import 'package:dating_app/presentation/bloc/home/home_state.dart';

class MockUserRepository extends Mock implements UserRepository {}

UserEntity _fakeUser(String id) => UserEntity(
      id: id,
      fullName: 'Test User',
      firstName: 'Test',
      age: 25,
      gender: 'female',
      city: 'Pune',
      state: 'Maharashtra',
      country: 'India',
      thumbnailUrl: '',
      largePhotoUrl: '',
      email: 'test@example.com',
      phone: '',
      dateOfBirth: DateTime(1999),
      registeredDate: DateTime(2020),
      isOnline: true,
      matchPercent: 90,
      trustPercent: 95,
      replyTimeMinutes: 5,
      heightCm: 165,
      profession: 'Designer',
      relationshipGoal: 'Serious relationship',
      distanceKm: 5,
      aboutMe: 'About me text',
    );

void main() {
  late MockUserRepository repository;
  late GetUsersUseCase useCase;

  setUp(() {
    repository = MockUserRepository();
    useCase = GetUsersUseCase(repository);
  });

  group('HomeBloc', () {
    blocTest<HomeBloc, HomeState>(
      'emits [HomeLoading, HomeLoaded] when profiles load successfully',
      build: () {
        when(() => repository.getHomeProfiles(results: any(named: 'results'), seed: any(named: 'seed')))
            .thenAnswer((_) async => [_fakeUser('1'), _fakeUser('2')]);
        return HomeBloc(useCase);
      },
      act: (bloc) => bloc.add(const HomeFetchProfilesRequested()),
      expect: () => [
        const HomeLoading(),
        isA<HomeLoaded>().having((s) => s.profiles.length, 'profiles.length', 2),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'emits [HomeLoading, HomeError] when repository throws',
      build: () {
        when(() => repository.getHomeProfiles(results: any(named: 'results'), seed: any(named: 'seed')))
            .thenThrow(Exception('network error'));
        return HomeBloc(useCase);
      },
      act: (bloc) => bloc.add(const HomeFetchProfilesRequested()),
      expect: () => [
        const HomeLoading(),
        isA<HomeError>(),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'removes top profile on HomeProfileSwiped and restores it on HomeUndoRequested',
      build: () {
        when(() => repository.getHomeProfiles(results: any(named: 'results'), seed: any(named: 'seed')))
            .thenAnswer((_) async => [_fakeUser('1'), _fakeUser('2')]);
        return HomeBloc(useCase);
      },
      act: (bloc) async {
        bloc.add(const HomeFetchProfilesRequested());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(const HomeProfileSwiped('2', true));
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(const HomeUndoRequested());
      },
      skip: 2,
      expect: () => [
        isA<HomeLoaded>().having((s) => s.profiles.length, 'profiles.length', 1),
        isA<HomeLoaded>().having((s) => s.profiles.length, 'profiles.length', 2),
      ],
    );
  });
}
