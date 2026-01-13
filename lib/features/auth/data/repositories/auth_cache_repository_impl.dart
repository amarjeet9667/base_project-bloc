import 'package:base_bloc/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_cache_repository.dart';
import '../datasources/auth_local_data_source.dart';

class AuthCacheRepositoryImpl implements AuthCacheRepository {
  final AuthLocalDataSource local;

  AuthCacheRepositoryImpl(this.local);

  @override
  Future<Either<Failure, User?>> getCachedUser() async {
    try {
      final user = await local.getCachedUser();
      return Right(user);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
