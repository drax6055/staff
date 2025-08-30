import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:pinput/pinput.dart';
import 'package:staff/dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Phone OTP Auth',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
        ),
      ),
      home: const AuthShell(),
    );
  }
}

class AuthShell extends StatelessWidget {
  const AuthShell({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(AuthController());
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;
          final cardWidth = isWide ? 480.0 : constraints.maxWidth * 0.92;

          return Stack(
            children: [
              // Decorative gradient background
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFF5F2FF), Color(0xFFEDE7FF)],
                  ),
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints.tightFor(width: cardWidth),
                  child: Card(
                    elevation: 10,
                    shadowColor: Colors.black26,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Obx(
                        () => AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          child: c.step.value == AuthStep.phone
                              ? const _PhoneStep(key: ValueKey('phone'))
                              : const _OtpStep(key: ValueKey('otp')),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// --------------------------- Controller ---------------------------

enum AuthStep { phone, otp }

class AuthController extends GetxController {
  // State
  final step = AuthStep.phone.obs;
  final dialingCode = '+91'.obs; // default India
  final isoCode = 'IN'.obs;
  final phone = ''.obs; // national number part (without dial code)
  final isPhoneValid = false.obs;

  final otp = ''.obs;
  final isVerifying = false.obs;
  final isSending = false.obs;

  // Resend timer
  final secondsLeft = 0.obs;
  Timer? _timer;

  // Simple validators
  bool validatePhone() {
    final n = phone.value.replaceAll(RegExp(r'\D'), '');
    // Basic length check (adjust as needed per country)
    final ok = n.length >= 7 && n.length <= 12;
    isPhoneValid.value = ok;
    return ok;
  }

  String get e164 =>
      '${dialingCode.value}${phone.value.replaceAll(RegExp(r'\s+'), '')}';

  // Simulate sending OTP (replace with Firebase or your backend)
  Future<void> sendOtp() async {
    if (!validatePhone()) return;
    isSending.value = true;
    await Future.delayed(const Duration(milliseconds: 800));

    // TODO: Integrate Firebase Auth here for production:
    // await FirebaseAuth.instance.verifyPhoneNumber(
    //   phoneNumber: e164,
    //   verificationCompleted: (cred) { /* auto-sign-in */ },
    //   verificationFailed: (e) { Get.snackbar('Error', e.message ?? 'Failed'); },
    //   codeSent: (verificationId, resendToken) { /* save verificationId */ },
    //   codeAutoRetrievalTimeout: (verificationId) { /* handle timeout */ },
    //   timeout: const Duration(seconds: 60),
    //   forceResendingToken: _resendToken,
    // );

    step.value = AuthStep.otp;
    _startCountdown(60);
    isSending.value = false;

    Get.snackbar(
      'OTP Sent',
      'We sent an OTP to $e164',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _startCountdown(int seconds) {
    _timer?.cancel();
    secondsLeft.value = seconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsLeft.value <= 1) {
        t.cancel();
        secondsLeft.value = 0;
      } else {
        secondsLeft.value--;
      }
    });
  }

  Future<void> verifyOtp() async {
    if (otp.value.length < 4) {
      Get.snackbar(
        'Invalid OTP',
        'Please enter the full code.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    isVerifying.value = true;
    await Future.delayed(const Duration(milliseconds: 800));

    // TODO: Replace with actual verify logic (Firebase/Backend)
    // final credential = PhoneAuthProvider.credential(verificationId: _vid, smsCode: otp.value);
    // await FirebaseAuth.instance.signInWithCredential(credential);

    isVerifying.value = false;

    // Navigate to next screen
    Get.off(() => DrawerScreen());
  }

  void resendOtp() {
    if (secondsLeft.value == 0) {
      sendOtp();
    }
  }

  void backToPhone() {
    step.value = AuthStep.phone;
    otp.value = '';
    _timer?.cancel();
    secondsLeft.value = 0;
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}

// --------------------------- Phone Step ---------------------------

class _PhoneStep extends StatelessWidget {
  const _PhoneStep({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Welcome',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Text(
          'Sign in with your phone number',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 24),

        // Phone input with country selector
        Obx(
          () => IntlPhoneField(
            key: const ValueKey('phone-field'),
            initialCountryCode: c.isoCode.value,
            decoration: const InputDecoration(labelText: 'Phone number'),
            disableLengthCheck: true, // we handle own validation
            showDropdownIcon: true,
            flagsButtonMargin: const EdgeInsets.only(right: 8),
            dropdownIconPosition: IconPosition.trailing,
            onChanged: (value) {
              c.dialingCode.value = '${value.countryCode}';
              c.isoCode.value = value.countryISOCode ?? c.isoCode.value;
              c.phone.value = value.number;
              c.validatePhone();
            },
            onCountryChanged: (country) {
              c.dialingCode.value = '+${country.dialCode}';
              c.isoCode.value = country.code;
            },
          ),
        ),
        const SizedBox(height: 8),
        Obx(
          () => AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: c.isPhoneValid.value ? 0 : 1,
            child: const Text(
              'Enter a valid phone number',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ),

        const SizedBox(height: 16),
        Obx(
          () => FilledButton.icon(
            onPressed: c.isSending.value
                ? null
                : () {
                    if (c.validatePhone()) c.sendOtp();
                  },
            icon: c.isSending.value
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sms),
            label: const Text('Get OTP'),
          ),
        ),

        const SizedBox(height: 18),
        Text(
          'By continuing you agree to our Terms & Privacy Policy.',
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

// --------------------------- OTP Step ---------------------------

class _OtpStep extends StatelessWidget {
  const _OtpStep({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: c.backToPhone,
              icon: const Icon(Icons.arrow_back_rounded),
            ),
            const SizedBox(width: 4),
            Text(
              'Verify OTP',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Obx(
          () => Text(
            'Code sent to ${c.e164}',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 24),

        Pinput(
          key: const ValueKey('otp-field'),
          length: 6,
          defaultPinTheme: PinTheme(
            width: 48,
            height: 56,
            textStyle: Theme.of(context).textTheme.titleLarge,
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onChanged: (v) => c.otp.value = v,
          onCompleted: (v) => c.otp.value = v,
          keyboardType: TextInputType.number,
        ),

        const SizedBox(height: 16),
        Obx(
          () => FilledButton(
            onPressed: c.isVerifying.value ? null : c.verifyOtp,
            child: c.isVerifying.value
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Verify & Continue'),
          ),
        ),

        const SizedBox(height: 12),
        Obx(
          () => TextButton(
            onPressed: c.secondsLeft.value == 0 ? c.resendOtp : null,
            child: Text(
              c.secondsLeft.value == 0
                  ? 'Resend code'
                  : 'Resend in ${c.secondsLeft.value}s',
            ),
          ),
        ),
      ],
    );
  }
}
