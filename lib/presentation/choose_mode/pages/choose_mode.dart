import 'dart:ui';
import 'package:avaneh/common/widgets/button/basic_app_button.dart';
import 'package:avaneh/core/configs/assets/app_images.dart';
import 'package:avaneh/core/configs/assets/app_vectors.dart';
import 'package:avaneh/presentation/auth/pages/signup_or_signin.dart';
import 'package:avaneh/presentation/choose_mode/bloc/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ChooseModePage extends StatelessWidget {
  const ChooseModePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(AppImages.chooseMode),
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(0.15)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: SvgPicture.asset(AppVectors.logo),
                ),
                const Spacer(),
                const Text(
                  'Choose Mode',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 40),
                BlocBuilder<ThemeCubit, ThemeMode>(
                  builder: (context, mode) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _ThemeButton(
                          asset: AppVectors.moon,
                          isSelected: mode == ThemeMode.dark,
                          onTap: () => context.read<ThemeCubit>().updateTheme(
                            ThemeMode.dark,
                          ),
                        ),
                        const SizedBox(width: 40),
                        _ThemeButton(
                          asset: AppVectors.sun,
                          isSelected: mode == ThemeMode.light,
                          onTap: () => context.read<ThemeCubit>().updateTheme(
                            ThemeMode.light,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),
                BasicAppButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) =>
                            const SignupOrSigninPage(),
                      ),
                    );
                  },
                  title: 'Continue',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeButton extends StatefulWidget {
  const _ThemeButton({
    required this.asset,
    required this.isSelected,
    required this.onTap,
  });

  final String asset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_ThemeButton> createState() => _ThemeButtonState();
}

class _ThemeButtonState extends State<_ThemeButton> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (_isPressed != value) {
      setState(() => _isPressed = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) {
        _setPressed(false);
        widget.onTap();
      },
      onTapCancel: () => _setPressed(false),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedScale(
            scale: _isPressed ? 0.88 : 1.0,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOut,
            child: ClipOval(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xff30393c).withOpacity(0.5),
                  ),
                  child: SvgPicture.asset(widget.asset, fit: BoxFit.none),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            opacity: widget.isSelected ? 1.0 : 0.0,
            child: CustomPaint(
              size: const Size(48, 10),
              painter: _CrescentPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CrescentPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(w / 2, h * 1.8, w, 0)
      ..quadraticBezierTo(w / 2, h * 1.2, 0, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
