import 'package:hooks_riverpod/hooks_riverpod.dart';

final authProvider = AsyncNotifierProvider<AuthNotifier, String>(
  AuthNotifier.new,
);

class AuthNotifier extends AsyncNotifier<String> {
  @override
  Future<String> build() async => '';
}

// class AuthNotifier extends AsyncNotifier<User> with HasStorage, HasApiNew {
//   /// ключ в хранилище
//   static const prefsKey = 'tokens';

//   @override
//   Future<User> build() async => fetch();

//   /// данные пользователя
//   User get user => state.value ?? User();

//   /// авторизован ли пользователь
//   bool get isAuthenticated => state.isSuccess && user.id.isNotEmpty;

//   /// если пользователь администратор
//   bool get isRoot => user.role.isRoot;

//   /// если пользователь администратор
//   bool get isAdmin => user.role.isAdministrator;

//   /// если пользователь менеджер
//   bool get isManager => user.role.isManager;

//   /// если пользователь агент
//   bool get isAgent => user.role.isAgent;

//   /// получаем профиль пользователя
//   Future<User> fetch() async {
//     //return await api.getAccount();

//     late final User user;
//     try {
//       user = await api.getAccount();
//     } catch (exception) {
//       user = const User();
//     }
//     return user;
//   }

//   /// авторизация на сервере
//   Future<User> signin(AuthTokens authTokens) async {
//     state = const AsyncValue.loading();
//     state = await AsyncValue.guard(() async {
//       /// сохраняем ключи авторизации
//       await storage.writeSecure(prefsKey, authTokens.toJson());

//       /// получаем профиль пользователя
//       return fetch();
//     });

//     return state.value ?? const User();
//   }

//   /// выход из профиля
//   Future<void> signout() async {
//     /// удаляем ключи авторизации
//     await storage.removeSecure(prefsKey);

//     state = const AsyncValue.error('Unauthenticated.', StackTrace.empty);
//   }
// }
