import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/orders/data/datasources/order_remote_datasource.dart';
import '../../features/orders/data/repositories/order_repository_impl.dart';
import '../../features/orders/domain/repositories/order_repository.dart';
import '../../features/orders/domain/usecases/create_order.dart';
import '../../features/orders/presentation/bloc/order_bloc.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

void initDependencies() {
  //api client
  sl.registerLazySingleton<Dio>(() => DioClient().createDio());

  //data
  sl.registerLazySingleton<OrderRemoteDatasource>(
    () => OrderRemoteDatasourceImpl(sl()),
  );

  //domain
  sl.registerLazySingleton<OrderRepository>(() => OrderRepositoryImpl(sl()));

  //usecases
  sl.registerLazySingleton(() => CreateOrder(sl()));

  //bloc
  sl.registerFactory(() => OrderBloc(sl()));
}
