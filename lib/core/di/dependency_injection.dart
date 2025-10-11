import 'package:dio/dio.dart';
import 'package:laza_ecommerce_app/core/api/api_consumer.dart';
import 'package:get_it/get_it.dart';
import 'package:laza_ecommerce_app/core/api/dio_consumer.dart';
import 'package:laza_ecommerce_app/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:laza_ecommerce_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:laza_ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:laza_ecommerce_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:laza_ecommerce_app/features/products/data/datasource/products_remote_data_source.dart';
import 'package:laza_ecommerce_app/features/products/data/repositories/products_repository_impl.dart';
import 'package:laza_ecommerce_app/features/products/domain/repositories/products_repository.dart';
import 'package:laza_ecommerce_app/features/products/presentation/cubit/products_cubit.dart';

// added imports for categories and home
import 'package:laza_ecommerce_app/features/categories/data/datasource/categories_remote_data_source.dart';
import 'package:laza_ecommerce_app/features/categories/data/repositories/categories_repository_impl.dart';
import 'package:laza_ecommerce_app/features/categories/domain/repositories/categories_repository.dart';
import 'package:laza_ecommerce_app/features/home/presentation/cubit/home_cubit.dart';

final GetIt getIt = GetIt.instance;

void setupDependencyInjection() {
  // Dio Setup
  getIt.registerSingleton<Dio>(Dio());

  // ApiConsumer Setup
  getIt.registerLazySingleton<ApiConsumer>(
    () => DioConsumer(dio: getIt<Dio>()),
  );

  // Auth
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(getIt<ApiConsumer>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<AuthRemoteDataSource>()),
  );
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepository>()));

  // Products
  getIt.registerLazySingleton<ProductsRemoteDataSource>(
    () => ProductsRemoteDataSourceImpl(getIt<ApiConsumer>()),
  );
  getIt.registerLazySingleton<ProductsRepository>(
    () => ProductsRepositoryImpl(getIt<ProductsRemoteDataSource>()),
  );
  getIt.registerFactory<ProductsCubit>(
    () => ProductsCubit(getIt<ProductsRepository>()),
  );

  // Categories
  getIt.registerLazySingleton<CategoriesRemoteDataSource>(
    () => CategoriesRemoteDataSourceImpl(getIt<ApiConsumer>()),
  );
  getIt.registerLazySingleton<CategoriesRepository>(
    () => CategoriesRepositoryImpl(getIt<CategoriesRemoteDataSource>()),
  );

  // Home cubit (depends on both categories & products repos)
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(
      categoriesRepo: getIt<CategoriesRepository>(),
      productsRepo: getIt<ProductsRepository>(),
    ),
  );
}
