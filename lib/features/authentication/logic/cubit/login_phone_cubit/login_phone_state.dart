part of 'login_phone_cubit.dart';

class LoginPhoneState extends Equatable {
  const LoginPhoneState({
    this.phone = const Phone.initial(),
    this.otpCode = const OTP.initial(),
    this.countryCode = const CountryCode.initial(),
    this.status = FormzSubmissionStatus.initial,
    this.otpPhone,
    this.errorMessage,
  });
  final Phone phone;
  final OTP otpCode;
  final FormzSubmissionStatus status;
  final CountryCode countryCode;
  final String? otpPhone;
  final String? errorMessage;

  @override
  List<Object?> get props => [phone, otpCode, countryCode, status, otpPhone, errorMessage];

  LoginPhoneState copyWith({
    Phone? phone,
    OTP? otpCode,
    FormzSubmissionStatus? status,
    CountryCode? countryCode,
    String? otpPhone,
    String? errorMessage,
    bool resetError = false,
  }) {
    return LoginPhoneState(
      phone: phone ?? this.phone,
      otpCode: otpCode ?? this.otpCode,
      status: status ?? this.status,
      countryCode: countryCode ?? this.countryCode,
      otpPhone: otpPhone ?? this.otpPhone,
      errorMessage: resetError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
