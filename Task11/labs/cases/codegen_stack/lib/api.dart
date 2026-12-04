import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'models/product.dart';

part 'api.g.dart';

@RestApi(baseUrl: 'https://api.example.dev')
abstract class Api {
  factory Api(Dio dio, {String? baseUrl}) = _Api;

  @GET('/products')
  Future<List<Product>> products();

  @GET('/products/{id}')
  Future<Product> product(@Path('id') int id);

  @POST('/products')
  Future<Product> create(@Body() Product product);
}
