import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:kahwa/features/Coffees/data/data%20source/remote/firebase/coffee_firebase_data_source_impl.dart';
import 'package:kahwa/features/Coffees/data/repo/coffee_repo_impl.dart';
import 'package:kahwa/features/Coffees/domain/repo/coffee_repo.dart';
import 'package:kahwa/features/Coffees/domain/useCase/add_coffee_use_case.dart';
import 'package:kahwa/features/Coffees/domain/useCase/delete_coffee_use_case.dart';
import 'package:kahwa/features/Coffees/domain/useCase/get_coffee_use_case.dart';
import 'package:kahwa/features/Coffees/domain/useCase/update_coffee_use_case.dart';
import 'package:kahwa/features/categories/data/data%20source/remote/firebase/category_firebase_data_source.dart';
import 'package:kahwa/features/categories/data/data%20source/remote/firebase/category_firebase_data_source_impl.dart';
import 'package:kahwa/features/categories/data/repo/category_repo_impl.dart';
import 'package:kahwa/features/categories/domain/repo/category_repo.dart';
import 'package:kahwa/features/categories/domain/useCase/add_category_use_case.dart';
import 'package:kahwa/features/categories/domain/useCase/delete_category_use_case.dart';
import 'package:kahwa/features/categories/domain/useCase/update_category_use_case.dart';
import 'package:kahwa/features/categories/presentation/manager/category_cubit.dart';
import 'package:kahwa/features/favourites/presentation/manager/favorites_cubit.dart';
import 'package:kahwa/features/orders/data/data%20source/remote/firebase/order_firebase_data_source.dart';
import 'package:kahwa/features/orders/data/data%20source/remote/firebase/order_firebase_data_source_impl.dart';
import 'package:kahwa/features/orders/data/repo/order_repo_impl.dart';
import 'package:kahwa/features/orders/domain/repo/order_repo.dart';
import 'package:kahwa/features/orders/domain/useCase/add_order_use_case.dart';
import 'package:kahwa/features/orders/domain/useCase/get_order_use_case.dart';
import 'package:kahwa/features/orders/domain/useCase/update_order_status_use_case.dart';
import 'package:kahwa/features/orders/presentation/manager/order_cubit.dart';

import '../features/Coffees/data/data source/local/menu_local_data_source.dart';
import '../features/Coffees/data/data source/remote/firebase/coffee_firebase_data_source.dart';
import '../features/Coffees/presentation/manager/coffee_cubit.dart';
import '../features/authentication/data/data source/auth_remote_data_source.dart';
import '../features/authentication/data/repo/auth_repo_impl.dart';
import '../features/authentication/domain/UseCase/sign_in_use_case.dart';
import '../features/authentication/domain/UseCase/sign_up_use_case.dart';
import '../features/authentication/domain/repo/auth_repo.dart';
import '../features/authentication/presentation/manager/cubit/auth_cubit.dart';
import '../features/categories/domain/useCase/get_all_category_use_case.dart';
import '../features/orders/presentation/manager/cart_cubit.dart';
final getIt = GetIt.instance;
void setupDi() {
  getIt.registerLazySingleton<FirebaseFirestore>((){
    return FirebaseFirestore.instance;
  });
  getIt.registerLazySingleton<CategoryFirebaseDataSource>((){
    return CategoryFirebaseDataSourceImpl(firestore: getIt());
  });
  getIt.registerLazySingleton<CategoryRepo>((){
    return CategoryRepoImpl(dataSource: getIt());
  }
  );
  getIt.registerLazySingleton<GetAllCategoryUseCase>(() => GetAllCategoryUseCase(repo: getIt()));
  getIt.registerLazySingleton<DeleteCategoryUseCase>(() => DeleteCategoryUseCase(repo: getIt()));
  getIt.registerLazySingleton<UpdateCategoryUseCase>(() => UpdateCategoryUseCase(repo: getIt()));
  getIt.registerLazySingleton<AddCategoryUseCase>(() => AddCategoryUseCase(repo: getIt()));
  getIt.registerFactory<CategoryCubit>(() {
    return CategoryCubit(
      updateCategoryUseCase: getIt(),
      getAllCategoryUseCase: getIt(),
      deleteCategoryUseCase: getIt(),
      addCategoryUseCase: getIt(),
    );
  });
  getIt.registerLazySingleton<CoffeeFirebaseDataSource>((){
    return CoffeeFirebaseDataSourceImpl(firestore: getIt());
  });
  getIt.registerLazySingleton(() => MenuLocalDataSource());

  getIt.registerLazySingleton<CoffeeRepo>((){
    return CoffeeRepoImpl(dataSource: getIt(), localDataSource: getIt());
  }
  );
  getIt.registerLazySingleton<GetCoffeeUseCase>(() => GetCoffeeUseCase(repo: getIt()));
  getIt.registerLazySingleton<DeleteCoffeeUseCase>(() => DeleteCoffeeUseCase(repo: getIt()));
  getIt.registerLazySingleton<UpdateCoffeeUseCase>(() => UpdateCoffeeUseCase(repo: getIt()));
  getIt.registerLazySingleton<AddCoffeeUseCase>(() => AddCoffeeUseCase(repo: getIt()));
  getIt.registerLazySingleton<CoffeeCubit>(() {
    return CoffeeCubit(addCoffeeUseCase: getIt(), deleteCoffeeUseCase: getIt(), getCoffeeUseCase: getIt(), updateCoffeeUseCase: getIt()

    );


  });
  getIt.registerLazySingleton<OrderFirebaseDataSource>((){
    return OrderFirebaseDataSourceImpl(firestore: getIt());
  });
  getIt.registerLazySingleton<OrderRepo>((){
    return OrderRepoImpl(dataSource: getIt());
  }
  );
  getIt.registerLazySingleton<GetOrderUseCase>(() => GetOrderUseCase(repo: getIt()));
  getIt.registerLazySingleton<UpdateOrderStatusUseCase>(() =>UpdateOrderStatusUseCase(repo: getIt()));
  getIt.registerLazySingleton<AddOrderUseCase>(() => AddOrderUseCase(repo: getIt()));
  getIt.registerLazySingleton<OrderCubit>(() {
    return OrderCubit( addOrderUseCase: getIt(), updateOrderStatusUseCase: getIt(), getOrderUseCase: getIt()

    );


  });
  getIt.registerLazySingleton<CartCubit>(() => CartCubit());
  getIt.registerLazySingleton<FavoritesCubit>(() => FavoritesCubit());
  getIt.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSource(FirebaseAuth.instance),
  );
  getIt.registerLazySingleton<AuthRepo>(() => AuthRepoImpl(getIt()));

  getIt.registerLazySingleton<SignInUseCase>(() => SignInUseCase( authRepo: getIt()));
  getIt.registerLazySingleton<SignUpUseCase>(() => SignUpUseCase(authRepo: getIt()));
  getIt.registerLazySingleton<AuthCubit>(
        () => AuthCubit(signInUseCase: getIt(), signUpUseCase: getIt()),
  );






}
