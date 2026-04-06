import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/core/routes/route_key.dart';
import 'package:telegram_app/features/login/screens/bloc/login_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';



class LoginScreen extends HookWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final phoneNumberController = useTextEditingController(
      text: '966123456789',
    );
    final loadingKey = GlobalKey();

    return Scaffold(
          backgroundColor: GeneralColor.backGroundScreenColor,

          body: BlocListener<LoginBloc, LoginState>(
            listener: (context, state) async {
              if (loadingKey.currentContext != null &&
                  loadingKey.currentContext!.mounted) {
                context.pop();
              }

              switch (state) {
                case LoginInitial _:
                  break;
                case LoadingState _:
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => Center(
                      key: loadingKey,
                      child: CircularProgressIndicator(),
                    ),
                  );
                  break;
                case SuccessState _:
                  context.go(RouteKey.chat);
                  break;
                case ErrorState _:
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: GeneralColor.mainRedColor,
                      title: Text(state.message)
                          .animate(onPlay: (controller) => controller.repeat())
                          .shimmer(duration: 2.seconds),
                      content: Lottie.asset(
                        'lottie/draw.json',
                        height: 160,
                        repeat: true,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            context.pop();
                          },
                          child: Text('Try Again!')
                              .animate(
                                onPlay: (controller) => controller.repeat(),
                              )
                              .shimmer(duration: 1.seconds),
                        ),
                      ],
                    ),
                  );
              }
            },
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: .center,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Your phone number',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Please confirm your country code\nand enter your phone number.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 32),

                    InkWell(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'Country',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black54,
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Phone Number Input
                    TextField(
                      controller: phoneNumberController,
                      onTapOutside: (value) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: 'Phone number',
                        prefixText: '+ ',
                        prefixStyle: const TextStyle(
                          fontSize: 18,
                          color: Colors.black,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: GeneralColor.mainBlueColor,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: () {
              context.read<LoginBloc>().add(
                LoginRequestEvent(phoneNumber: phoneNumberController.text),
              );
            },
            backgroundColor: GeneralColor.mainBlueColor,
            child: Icon(
              Icons.arrow_forward,
              color: GeneralColor.mainWhiteColor,
            ),
          ),
        );
  }
}
