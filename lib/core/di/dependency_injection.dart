import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/Category/data/data_source/category_data_source.dart';
import '../../features/Category/data/repo/category_repo.dart';
import '../../features/Category/logic/category_cubit.dart';
import '../../features/authentication/forgetpassword/data/datasource/forgotpass_datasource.dart';
import '../../features/authentication/forgetpassword/data/repo/forgotpass_repo.dart';
import '../../features/authentication/forgetpassword/logic/forgotpass_cubit.dart';
import '../../features/authentication/login/data/datasource/login_datasource.dart';
import '../../features/authentication/login/data/repo/login_repo.dart';
import '../../features/authentication/login/logic/login_cubit.dart';
import '../../features/authentication/otp/data/datasource/otp_datasource.dart';
import '../../features/authentication/otp/data/repo/otp_repo.dart';
import '../../features/authentication/otp/logic/otp_cubit.dart';
import '../../features/authentication/register/data/datasource/register_datasource.dart';
import '../../features/authentication/register/data/repo/register_repo.dart';
import '../../features/authentication/register/logic/register_cubit.dart';
import '../../features/authentication/resetpassword/data/datasource/reset_pass_datasource.dart';
import '../../features/authentication/resetpassword/data/repo/resetpass_repo.dart';
import '../../features/authentication/resetpassword/logic/reset_pass_cubit.dart';
import '../../features/button_navigation/logic/button_navigation_cubit.dart';
import '../../features/cart/data/datasource/cart_datasorce.dart';
import '../../features/cart/data/repo/cart_repo.dart';
import '../../features/cart/logic/cart_cubit.dart';
import '../../features/explore/data/data_source/explore_datasource.dart';
import '../../features/explore/data/repo/explore_repo.dart';
import '../../features/explore/logic/explore_cubit.dart';
import '../../features/favourite/data/datasource/favourite_datasource.dart';
import '../../features/favourite/data/repo/favourite_repo.dart';
import '../../features/favourite/logic/favourite_cubit.dart';
import '../../features/item/data/datasource/item_datasource.dart';
import '../../features/item/data/repo/item_repo.dart';
import '../../features/item/logic/item_cubit.dart';
import '../network/api_factory.dart';
import '../network/api_services.dart';

final getit = GetIt.instance;
Future<void> setupGetit() async {
  Dio dio = DioFactory.getDio();
  getit.registerLazySingleton<ApiServices>(() => ApiServices(dio: dio));

  //Bottom Nav
  getit.registerFactory<BottomNavigationCubit>(() => BottomNavigationCubit());

  //Category
  getit.registerLazySingleton<Categorydatasource>(
    () => Categorydatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<CategoryRepo>(
    () => CategoryRepo(categorydatasource: getit<Categorydatasource>()),
  );
  getit.registerFactory<CategoryCubit>(
    () => CategoryCubit(getit<CategoryRepo>()),
  );

  //Explore
  getit.registerLazySingleton<ExploreDatasource>(
    () => ExploreDatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<ExploreRepo>(
    () => ExploreRepo(exploreDatasource: getit<ExploreDatasource>()),
  );
  getit.registerFactory<ExploreCubit>(() => ExploreCubit(getit<ExploreRepo>()));

  //item details
  getit.registerLazySingleton<ItemDdetailsDatasource>(
    () => ItemDdetailsDatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<ItemdetailsRepo>(
    () => ItemdetailsRepo(
      itemDdetailsDatasource: getit<ItemDdetailsDatasource>(),
    ),
  );
  getit.registerFactory<ItemCubit>(() => ItemCubit(getit<ItemdetailsRepo>()));

  //register details
  getit.registerLazySingleton<RegisterDatasource>(
    () => RegisterDatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<RegisterRepo>(
    () => RegisterRepo(registerDatasource: getit<RegisterDatasource>()),
  );
  getit.registerFactory<RegisterCubit>(
    () => RegisterCubit(getit<RegisterRepo>()),
  );

  // otp

  getit.registerLazySingleton<OtpDatasource>(
    () => OtpDatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<OtpRepo>(
    () => OtpRepo(otpDatasource: getit<OtpDatasource>()),
  );
  getit.registerFactory<OtpCubit>(() => OtpCubit(getit<OtpRepo>()));

  // login

  getit.registerLazySingleton<LoginDatasource>(
    () => LoginDatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<LoginRepo>(
    () => LoginRepo(loginDatasource: getit<LoginDatasource>()),
  );
  getit.registerFactory<LoginCubit>(() => LoginCubit(getit<LoginRepo>()));

  // forgot password

  getit.registerLazySingleton<ForgotpassDatasource>(
    () => ForgotpassDatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<ForgotpassRepo>(
    () => ForgotpassRepo(forgotpassDatasource: getit<ForgotpassDatasource>()),
  );
  getit.registerFactory<ForgotpassCubit>(
    () => ForgotpassCubit(getit<ForgotpassRepo>()),
  );

  // reset password

  getit.registerLazySingleton<ResetpassDatasource>(
    () => ResetpassDatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<ResetpassRepo>(
    () => ResetpassRepo(resetpassDatasource: getit<ResetpassDatasource>()),
  );
  getit.registerFactory<ResetPassCubit>(
    () => ResetPassCubit(getit<ResetpassRepo>()),
  );

  //favourite

  getit.registerLazySingleton<FavouriteDatasource>(
    () => FavouriteDatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<FavouriteRepo>(
    () => FavouriteRepo(favouriteDatasource: getit<FavouriteDatasource>()),
  );
  getit.registerFactory<FavouriteCubit>(
    () => FavouriteCubit(getit<FavouriteRepo>()),
  );

  //cart
  getit.registerLazySingleton<CartDatasource>(
    () => CartDatasource(apiServices: getit<ApiServices>()),
  );
  getit.registerLazySingleton<CartRepo>(
    () => CartRepo(cartDatasource: getit<CartDatasource>()),
  );
  getit.registerFactory<CartCubit>(() => CartCubit(getit<CartRepo>()));
}
