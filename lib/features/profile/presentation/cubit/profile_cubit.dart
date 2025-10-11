import 'package:bloc/bloc.dart';
import 'package:laza_ecommerce_app/features/auth/data/datasource/auth_remote_data_source.dart';

import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final AuthRemoteDataSource remote;

  ProfileCubit(this.remote) : super(ProfileInitial());

  Future<void> loadMe() async {
    try {
      emit(ProfileLoading());
      final me = await remote.me();
      emit(ProfileLoaded(me));
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }
}
