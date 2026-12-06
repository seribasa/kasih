part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class ProfileGetEvent extends ProfileEvent {}

class ProfileUpdateEvent extends ProfileEvent {
  const ProfileUpdateEvent();

  @override
  List<Object> get props => [];
}

class ProfileUpdateAvatarEvent extends ProfileEvent {
  final File file;

  const ProfileUpdateAvatarEvent(this.file);

  @override
  List<Object> get props => [file];
}

class OnChangeNameEvent extends ProfileEvent {
  final String name;

  const OnChangeNameEvent(this.name);

  @override
  List<Object> get props => [name];
}

class OnChangePlaceOfBirthEvent extends ProfileEvent {
  final String placeOfBirth;

  const OnChangePlaceOfBirthEvent(this.placeOfBirth);

  @override
  List<Object> get props => [placeOfBirth];
}

class OnChangeDateOfBirthEvent extends ProfileEvent {
  final DateTime dateOfBirth;

  const OnChangeDateOfBirthEvent(this.dateOfBirth);

  @override
  List<Object> get props => [dateOfBirth];
}

class OnChangeIdentityNumberEvent extends ProfileEvent {
  final String identityNumber;

  const OnChangeIdentityNumberEvent(this.identityNumber);

  @override
  List<Object> get props => [identityNumber];
}

class OnChangeFamilyCardNumberEvent extends ProfileEvent {
  final String familyCardNumber;

  const OnChangeFamilyCardNumberEvent(this.familyCardNumber);

  @override
  List<Object> get props => [familyCardNumber];
}

class OnChangeJobEvent extends ProfileEvent {
  final String job;

  const OnChangeJobEvent(this.job);

  @override
  List<Object> get props => [job];
}

class OnChangeBloodTypeEvent extends ProfileEvent {
  final String bloodType;

  const OnChangeBloodTypeEvent(this.bloodType);

  @override
  List<Object> get props => [bloodType];
}

class VerifyEmailEvent extends ProfileEvent {
  const VerifyEmailEvent();

  @override
  List<Object> get props => [];
}
