import 'dart:async';

import 'package:kasih/core/utils/constant.dart';
import 'package:kasih/core/widgets/button_custom.dart';
import 'package:kasih/core/widgets/snackbar_custom.dart';
import 'package:kasih/routers/route_paths/route_paths.dart';
import 'package:go_router/go_router.dart';

import '../../logic/bloc/authentication_bloc/authentication_bloc.dart';
import '../../logic/cubit/login_phone_cubit/login_phone_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class OTPForm extends StatefulWidget {
  const OTPForm({Key? key}) : super(key: key);
  @override
  _OTPFormState createState() => _OTPFormState();
}

class _OTPFormState extends State<OTPForm> {
  static const maxSeconds = 60;
  int seconds = maxSeconds;
  bool newCode = false;
  Timer? _timer;

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) {
        _timer?.cancel();
        return;
      }
      if (seconds > 0) {
        setState(() {
          seconds--;
        });
      } else {
        setState(() {
          newCode = true;
        });
        _timer?.cancel();
      }
    });
  }

  @override
  void initState() {
    startTimer();
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    void reloadCodeSent(String phone) {
      context.read<LoginPhoneCubit>().resendOtp();
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('Kode OTP dikirim ulang ke $phone')),
        );
    }

    return BlocListener<LoginPhoneCubit, LoginPhoneState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status.isFailure) {
          snackbarCustom(
            state.errorMessage ?? 'Otentikasi gagal!',
          ).show(context);
        } else if (state.status.isSuccess) {
          BlocProvider.of<AuthenticationBloc>(context).add(LoggedIn());
          context.pushReplacement(RoutePaths.root);
        }
      },
      child: Column(
        children: [
          const Text(
            AppConstant.ENTER_OTP,
            style: TextStyle(
              fontSize: 20,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 50.0),
          Align(
            alignment: Alignment.topLeft,
            child: BlocBuilder<LoginPhoneCubit, LoginPhoneState>(
              builder: (context, state) {
                return Text(
                  "${AppConstant.HANDPHONE_LABEL}: ${state.countryCode.value + state.phone.value}",
                  style: const TextStyle(fontSize: 15, color: Colors.black),
                );
              },
            ),
          ),
          const SizedBox(height: 5.0),
          const _OTPCodeInput(),
          const SizedBox(height: 16),
          const _LoginButton(),
          const SizedBox(height: 16),
          const Text(AppConstant.OTP_DONT_RECEIVE_QUESTION),
          const SizedBox(height: 10),
          !newCode && seconds > 0
              ? Row(
                children: [
                  const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(),
                  ),
                  const SizedBox(width: 10),
                  Text("${AppConstant.WAIT} $seconds ..."),
                ],
              )
              : BlocBuilder<LoginPhoneCubit, LoginPhoneState>(
                builder: (context, state) {
                  return InkWell(
                    child: const Text(
                      AppConstant.ASK_NEW_CODE,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    onTap: () {
                      reloadCodeSent(state.phone.value);
                      setState(() {
                        seconds = maxSeconds;
                        newCode = false;
                      });
                      startTimer();
                    },
                  );
                },
              ),
        ],
      ),
    );
  }
}

class _OTPCodeInput extends StatefulWidget {
  const _OTPCodeInput({Key? key}) : super(key: key);

  @override
  State<_OTPCodeInput> createState() => _OTPCodeInputState();
}

class _OTPCodeInputState extends State<_OTPCodeInput> {
  bool _obscureOtp = true;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginPhoneCubit, LoginPhoneState>(
      buildWhen: (previous, current) => previous.otpCode != current.otpCode,
      builder: (context, state) {
        return TextField(
          key: const Key('loginPhoneForm_otpCodeInput_textField'),
          onChanged:
              (otpCode) =>
                  context.read<LoginPhoneCubit>().otpCodeChanged(otpCode),
          keyboardType: TextInputType.number,
          obscureText: _obscureOtp,
          autocorrect: false,
          enableSuggestions: false,
          maxLength: 6,
          decoration: InputDecoration(
            labelText: 'OTP Code',
            helperText: 'contoh: 000000',
            suffixIcon: IconButton(
              key: const Key('loginPhoneForm_otpCodeVisibility_iconButton'),
              tooltip:
                  _obscureOtp ? 'Tampilkan kode OTP' : 'Sembunyikan kode OTP',
              icon: Icon(_obscureOtp ? Icons.visibility : Icons.visibility_off),
              onPressed: () {
                setState(() {
                  _obscureOtp = !_obscureOtp;
                });
              },
            ),
          ),
        );
      },
    );
  }
}

class _LoginButton extends StatelessWidget {
  const _LoginButton({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginPhoneCubit, LoginPhoneState>(
      builder: (context, state) {
        return ButtonCustom(
          loading: state.status.isInProgress,
          child: const Text(
            AppConstant.VERIFY,
            style: TextStyle(fontSize: 15.0, color: Colors.white),
          ),
          onPressed:
              state.status.isInProgress
                  ? null
                  : () {
                    if (state.otpCode.isValid) {
                      context.read<LoginPhoneCubit>().verifyOtp();
                    } else {
                      snackbarCustom(AppConstant.OTP_NOT_VALID).show(context);
                    }
                  },
        );
      },
    );
  }
}
