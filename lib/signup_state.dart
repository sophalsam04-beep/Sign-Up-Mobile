abstract class SignupState{}

class SignupInitial extends SignupState{}
class SignupLoading extends SignupState{}
class SignupSucces extends SignupState{}
class SignupFailure extends SignupState{
    // create new message
    final String message;
    
    SignupFailure(this.message);

}