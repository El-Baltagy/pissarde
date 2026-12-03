part of 'profile_cubit.dart';

@immutable
abstract class ProfileState {}

class ProfileLoaded extends ProfileState {
  ProfileLoaded({
    this.deleteAccountState,
    this.getListHolidaysState,
    this.allWorkersEmit,
    this.refreshOrInit,
  });

  final BaseEmit? allWorkersEmit, getListHolidaysState, deleteAccountState;
  final ProfileState? refreshOrInit;

  ProfileLoaded copyWith({
    BaseEmit? deleteAccountState,
    BaseEmit? getListHolidaysState,
    BaseEmit? allWorkersEmit,
    ProfileState? refreshOrInit,
  }) {
    return ProfileLoaded(
      deleteAccountState: deleteAccountState ?? this.deleteAccountState,
      getListHolidaysState: getListHolidaysState ?? this.getListHolidaysState,
      allWorkersEmit: allWorkersEmit ?? this.allWorkersEmit,
      refreshOrInit: refreshOrInit ?? this.refreshOrInit,
    );
  }
}
