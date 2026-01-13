import 'package:base_bloc/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/user.dart';

abstract class AuthCacheRepository {
  Future<Either<Failure, User?>> getCachedUser();
}
