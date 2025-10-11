import 'package:equatable/equatable.dart';


sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object> get props => [];
}

final class ProfileInitial extends ProfileState {}

final class ProfileLoading extends ProfileState {}

final class ProfileLoaded extends ProfileState {
  final dynamic me;
  const ProfileLoaded(this.me);
}

final class ProfileFailure extends ProfileState {
  final String message;
  const ProfileFailure(this.message);
}
