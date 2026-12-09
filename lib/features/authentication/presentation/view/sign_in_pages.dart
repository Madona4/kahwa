import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kahwa/features/authentication/presentation/view/main_screen.dart';
import 'package:kahwa/features/authentication/presentation/view/widget/app_colors.dart';
import 'package:kahwa/features/authentication/presentation/view/widget/auth_form_section.dart';
import 'package:kahwa/features/authentication/presentation/view/widget/auth_header.dart';
import 'package:kahwa/features/authentication/presentation/view/widget/auth_submit_button.dart';
import 'package:kahwa/features/authentication/presentation/view/widget/auth_text_field.dart';

import '../../../../core/di.dart';
import '../../../Coffees/presentation/view/coffees_view.dart';
import '../manager/cubit/auth_cubit.dart';
import '../manager/cubit/auth_state.dart';

class SignInPages extends StatefulWidget {
  const SignInPages({super.key});

  @override
  State<SignInPages> createState() => _SignInPagesState();
}

class _SignInPagesState extends State<SignInPages> {
  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return BlocProvider.value(
      value: getIt<AuthCubit>(),
      child: Builder(
        builder: (context) => BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccess) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const MainScreen()),
              );
            } else if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage ?? 'Something went wrong'),
                ),
              );
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.cream,
            body: Column(
              children: [
                AuthHeader(topPadding: topPadding),
                Expanded(
                  child: BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) => AuthFormSection(
                      isLoading: state is AuthLoading,
                      onSubmit: (email, password, isLogin) {
                        final cubit = context.read<AuthCubit>();
                        if (isLogin) {
                          cubit.signIn(email: email, password: password);
                        } else {
                          cubit.signUp(email: email, password: password);
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
