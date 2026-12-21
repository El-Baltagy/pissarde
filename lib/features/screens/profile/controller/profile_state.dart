part of 'profile_cubit.dart';

@immutable
abstract class ProfileState {}

class ProfileLoaded extends ProfileState {
  ProfileLoaded({
    this.appVersionState,
    this.changePasswordState,
    this.deleteAccountState,
    this.getListHolidaysState,
    this.allWorkersEmit,
    this.refreshOrInit,
  });

  final BaseEmit? allWorkersEmit,
      getListHolidaysState,
      deleteAccountState,
      changePasswordState,
      appVersionState;
  final ProfileState? refreshOrInit;

  ProfileLoaded copyWith({
    BaseEmit? appVersionState,
    BaseEmit? changePasswordState,
    BaseEmit? deleteAccountState,
    BaseEmit? getListHolidaysState,
    BaseEmit? allWorkersEmit,
    ProfileState? refreshOrInit,
  }) {
    return ProfileLoaded(
      appVersionState: appVersionState ?? this.appVersionState,
      changePasswordState: changePasswordState ?? this.changePasswordState,
      deleteAccountState: deleteAccountState ?? this.deleteAccountState,
      getListHolidaysState: getListHolidaysState ?? this.getListHolidaysState,
      allWorkersEmit: allWorkersEmit ?? this.allWorkersEmit,
      refreshOrInit: refreshOrInit ?? this.refreshOrInit,
    );
  }
}
