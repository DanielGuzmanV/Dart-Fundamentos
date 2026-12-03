import 'dart:io';


void main() {

// Explicit declaration without immediate initialization
  print('\n=== Explicit Typing ===');
  String userRole;
  int age;
  double height;
  bool isDeveloper;

  userRole = 'administrado';
  age = 23;
  height = 1.70;
  isDeveloper = true;

  print('User role: $userRole');
  print('Age: $age');
  print('Height: $height');
  print('Is developer?: $isDeveloper');

  print('\n==================================');

  // List with explicit typing to prevent non-string entries
  final List<String> serverEndpoints = [
    'https://api.enclave.com/v1/users',
    'https://api.enclave.com/v1/auth',
  ];

  print('List of endpoints: $serverEndpoints');

  // Map with strict key-value pairs (String keys, int values)
  final Map<String, int> httpStatusCode = {
    'OK': 200,
    'CREATED': 201,
    'UNAUTHORIZED': 401,
    'NOT_FOUND': 404,
  };

  int? notFoundCode = httpStatusCode['NOT_FOUND'];
  print('Not found status code: $notFoundCode');

  print('\n==================================');

  // Type inference using 'var' with immediate initialization
  print('\n=== Type Inference ===');
  var accountBalance = 1500.50;
  // accountBalance = false; // Compile error
  var nameUser = 'Marcus';

  print('Account balance: $accountBalance');
  print('user account: $nameUser');

  print('\n==================================');

  // Simulated API response 
  final Map<String, dynamic> rawJsonResponse = {
    'user_id': 'usr_98231',
    'email': 'developer@enclave.dev',
    'is_active': true,
  };

  final UserProfile user = UserProfile.fromJson(rawJsonResponse);

  print('User ID: ${user.userId}');
  print('User Email: ${user.email}');
  print('Account Active: ${user.isActive}');

  print('\n==================================');

  final List<String> logMessages = [
    'Connection established',
    'Database sync completed',
    'Session expired',
  ];

  processList<String>(logMessages, (message) {
    print('[LOG]: ${message.toUpperCase()}');
  });

}

 // DTO (Data Transfer Object) class to hold structured data
class UserProfile {
  final String userId;
  final String email;
  final bool isActive;

  UserProfile({
    required this.userId,
    required this.email,
    required this.isActive,
  });

  // Factory constructor to convert dynamic Map into a strongly-typed Object
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      userId: json['user_id'] as String, 
      email: json['email'] as String, 
      isActive: json['is_active'] as bool,
    );
  }
}

// Bad practice: losing types with dynamic function signature
void processDataBad(List items) {
  // 'items' is treated as List<dynamic>
  for(var item in items) {
    print(item.toUpperCase()); // Might crash at runtime if an element is an integer
  }  
}

// Good practice: Strongly-typed generic function
void processList<T> (List<T> items, void Function(T item) action) {
  for(T item in items) {
    action(item);
  }
}

