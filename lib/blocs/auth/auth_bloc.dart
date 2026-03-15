import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;
import 'package:taskhub/blocs/auth/auth_event.dart';
import 'package:taskhub/blocs/auth/auth_state.dart';
import 'package:taskhub/models/user_model.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final _supabase = Supabase.instance.client;

  AuthBloc() : super(AuthInitial()) {
    on<AppStarted>(_onAppStarted);
    on<LoggedOut>(_logOut);
    on<LoggedIn>(_onLoggedIn);
  }

  void _emitAuthenticated(Emitter<AuthState> emit) {
    final user = _supabase.auth.currentUser;
    if (user != null) {
      final userModel = UserModel(
        id: user.id,
        email: user.email,
        username: user.userMetadata?['username'] as String?,
      );
      emit(Authenticated(userModel));
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final session = _supabase.auth.currentSession;

    if (session != null) {
      _emitAuthenticated(emit);
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> _logOut(LoggedOut event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await _supabase.auth.signOut();
      emit(Unauthenticated());
    } catch (_) {
      emit(Unauthenticated());
    }
  }

  Future<void> _onLoggedIn(LoggedIn event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    _emitAuthenticated(emit);
  }
}
