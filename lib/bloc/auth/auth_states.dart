sealed class AuthStates {
  const AuthStates();
}

class Initial extends AuthStates {
  const Initial();
}

class Loading extends AuthStates {}

class GoogleAuthSuccess extends AuthStates {}

class GoogleAuthFailure extends AuthStates {}
