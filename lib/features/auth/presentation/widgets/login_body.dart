import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_template/core/services/biometric_service.dart';
import 'package:flutter_clean_template/core/utils/app_imports.dart';
import 'package:flutter_clean_template/core/widgets/placeholder/app_loading_overlay.dart';
import 'package:flutter_clean_template/core/utils/enums/loading_state.dart';
import 'package:flutter_clean_template/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_clean_template/features/auth/presentation/cubit/auth_state.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void dispose() {
    _phoneNumberController.dispose();
    _idController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) async {},

      builder: (context, state) => AppLoadingOverlay(
        // color: Colors.transparent,
        isLoading: state.loginStatus == LoadingStatus.loading,
        child: AppScaffold(
          padding: EdgeInsets.symmetric(horizontal: 16),

          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  32.verticalSpace,
                  Text(
                    'Sign In',
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  24.verticalSpace,
                  AppTextField(
                    controller: _phoneNumberController,
                    title: 'Mobile No.',
                    hintText: 'Enter your number',
                    keyboardType: TextInputType.phone,
                    validator: (val) {
                      return _phoneNumberController.text
                          .trim()
                          .validatePhoneNumber;
                    },
                  ),
                  16.verticalSpace,
                  AppTextField(
                    controller: _idController,
                    title: 'Client ID',
                    hintText: 'Enter ID',
                    // keyboardType: TextInputType.number,
                    validator: (_) {
                      if (_idController.text.isEmpty) {
                        return 'Please enter client id';
                      }
                      return null;
                    },
                  ),
                  24.verticalSpace,
                  // 8.verticalSpace,
                  // Row(
                  //   children: [
                  //     Spacer(),
                  //     GestureDetector(
                  //       onTap: () => context.router.push(ForgotPasswordRoute()),
                  //       child: Text(
                  //         'Forgot Password?',
                  //         style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  //           color: AppColors.primaryDark,
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          label: 'Sign In',
                          onTap: () {
                            debugPrint("Current flavor: $appFlavor");
                            if (_formKey.currentState!.validate()) {
                              // context.router.push(
                              //   EnterPasswordRoute(
                              //     loginParam: LoginParam(
                              //       clientId: _idController.text.trim(),
                              //       password: '',
                              //       phone: _phoneNumberController.text.trim(),
                              //     ),
                              //   ),
                              // );
                            }
                          },
                        ),
                      ),
                      10.horizontalSpace,
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
