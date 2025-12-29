abstract class UserState {
  const UserState();
}

class UserInitial extends UserState {
  const UserInitial();
}

class UserLoading extends UserState {
  const UserLoading();
}

class UserLoaded extends UserState {
  final String name;
  final String email;
  final String department;
  final String role;

  const UserLoaded({
    required this.name,
    required this.email,
    required this.department,
    required this.role,
  });
}

class UserError extends UserState {
  final String message;

  const UserError(this.message);
}
