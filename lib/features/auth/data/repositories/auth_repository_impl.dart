import 'package:base_bloc/core/errors/failures.dart';
import 'package:base_bloc/core/network/network_info.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../datasources/auth_local_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final AuthLocalDataSource local;
  final INetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.remote,
    required this.local,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    if (await networkInfo.isConnected) {
      try {
        final user = await remote.login(email, password);
        await local.cacheUser(user);
        // await local.saveToken(user.token);
        await local.saveIsLoggedIn(true);
        return Right(user);
      } catch (e) {
        return Left(ServerFailure(e.toString()));
      }
    } else {
      return const Left(NetworkFailure('No internet'));
    }
  }


//-------------Is User Login-------------
  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final loggedIn = await local.getIsLoggedIn();
      return Right(loggedIn);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }


//-----------------Get Token---------------
 @override
  Future<Either<Failure, String?>> getToken() async {
    try {
      final token = await local.getToken();
      return Right(token);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

//-----------Logout-----------
  @override
  Future<void> logout() async {
    await local.logout();
  }
}
