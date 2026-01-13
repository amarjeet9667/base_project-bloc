import 'package:base_bloc/core/network/api_client.dart';
import 'package:base_bloc/core/network/api_endpoints.dart';
import 'package:base_bloc/features/auth/data/model/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> login(String email, String password) async {
    final String name = email.split('@').first;// remove when use api

    //----------Uncomment when you use real api-------------
    // final response = await client.post(  
    //   ApiEndpoints.login,
    //   data: {'email': email, 'password': password},
    // );
    
    // final json = response.data as Map<String, dynamic>; 
    // return UserModel.fromJson(json['user'] as Map<String, dynamic>);

    await Future.delayed(const Duration(seconds: 1));// remove when use api
    return UserModel(// remove when use api
      id: '1',
      name: name,
      email: email,
    );
  }
}
