import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/repositories/auth_repository.dart';

/// 인증 상태 스트림 Provider
final authStateProvider = StreamProvider<User?>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return repo.authStateStream.map((state) => state.session?.user);
});

/// 로그인 액션 Provider
final signInProvider = Provider<Future<void> Function()>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return () async {
    await repo.signInWithGoogle();
  };
});

/// 로그아웃 액션 Provider
final signOutProvider = Provider<Future<void> Function()>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return () async {
    await repo.signOut();
  };
});
