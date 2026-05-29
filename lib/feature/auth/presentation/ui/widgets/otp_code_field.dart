// ignore_for_file: deprecated_member_use, avoid_print

import 'package:ecoshid/feature/auth/presentation/cubit/otp_form/otp_form_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../../../../core/constants/app_colors.dart';


class OtpCodeField extends StatefulWidget {
  final TextEditingController controller;

  const OtpCodeField({super.key, required this.controller});

  @override
  State<OtpCodeField> createState() => _OtpCodeFieldState();
}

class _OtpCodeFieldState extends State<OtpCodeField>
    with SingleTickerProviderStateMixin {
  late List<FocusNode> _focusNodes;
  late List<TextEditingController> _controllers;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();

    _focusNodes = List.generate(4, (_) => FocusNode());
    _controllers = List.generate(4, (_) => TextEditingController());

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _shakeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 10.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 10.0, end: -10.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -10.0, end: 6.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 6.0, end: 0.0), weight: 1),
    ]).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.easeInOut),
    );

    /// 👇 فتح الكيبورد أول ما الصفحة تفتح
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });

    /// 👇 مهم: إعادة بناء UI عند تغيير الفوكس
    for (var node in _focusNodes) {
      node.addListener(() {
        setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.isNotEmpty) {
      if (index < 3) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    }
    _updateOtp();
  }

  void _onBackspace(int index) {
    if (_controllers[index].text.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
      _controllers[index - 1].clear();
      _updateOtp();
    }
  }

  void _updateOtp() {
    final otp = _controllers.map((e) => e.text).join();
    widget.controller.text = otp;
    context.read<OtpFormCubit>().updateOtp(otp);
  }

  void _triggerShake() {
    _shakeController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OtpFormCubit, OtpFormState>(
      listenWhen: (prev, curr) =>
      curr is OtpFormVerificationState && curr.message.isNotEmpty,
      listener: (context, state) {
        _triggerShake();
      },
      child: Column(
        children: [
          Gap(30.h),

          AnimatedBuilder(
            animation: _shakeAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(_shakeAnimation.value, 0),
                child: child,
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                final isFocused = _focusNodes[index].hasFocus;
                final hasValue = _controllers[index].text.isNotEmpty;

                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: SizedBox(
                    width: 55.w,
                    height: 55.w,
                    child: RawKeyboardListener(
                      focusNode: FocusNode(),
                      onKey: (event) {
                        if (event is RawKeyDownEvent &&
                            event.logicalKey ==
                                LogicalKeyboardKey.backspace) {
                          _onBackspace(index);
                        }
                      },
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.backGroundColor,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: isFocused
                                ? AppColors.primaryColor
                                : (hasValue
                                ? AppColors.primaryColor.withOpacity(0.5)
                                : AppColors.lineColor.withOpacity(0.2)),
                            width: 1.5,
                          ),
                        ),
                        child: TextField(
                          cursorColor: AppColors.primaryColor,
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          onChanged: (v) => _onChanged(v, index),

                          textAlign: TextAlign.center,
                          textAlignVertical: TextAlignVertical.center,

                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(1),
                            FilteringTextInputFormatter.digitsOnly,
                          ],

                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            height: 1,
                          ),

                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            isCollapsed: true,
                            contentPadding: EdgeInsets.zero,
                            counterText: "",
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          BlocBuilder<OtpFormCubit, OtpFormState>(
            builder: (context, state) {
              String? errorMessage;

              if (state is OtpFormVerificationState &&
                  state.message.isNotEmpty) {
                errorMessage = state.message;
              }

              final bool hasError = errorMessage != null;

              return AnimatedOpacity(
                opacity: hasError ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: AnimatedSlide(
                  offset: hasError ? Offset.zero : const Offset(0, -0.5),
                  duration: const Duration(milliseconds: 300),
                  child: hasError
                      ? Padding(
                    padding: EdgeInsets.only(top: 16.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: AppColors.errorColor,
                          size: 20.sp,
                        ),
                        Gap(8.w),
                        Text(
                          errorMessage!,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                            color: AppColors.errorColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  )
                      : const SizedBox.shrink(),
                ),
              );
            },
          ),

          Gap(24.h),
        ],
      ),
    );
  }
}