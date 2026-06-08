abstract class SignupEvent{}

class SignupButtonPressed extends SignupEvent{
      final String firstname;
      final String lastname;
      final String email;
      final String password;

      SignupButtonPressed({
        required this.firstname,
        required this.lastname,
        required this.email,
        required this.password,

        
      });
}
