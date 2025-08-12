import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'appTitle'.tr(),
          style: const TextStyle(
            fontFamily: 'Suwannaphum',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.language, color: Colors.white),
            onPressed: () {
              // التبديل بين العربي والإنجليزي
              if (context.locale.languageCode == 'en') {
                context.setLocale(const Locale('ar'));
              } else {
                context.setLocale(const Locale('en'));
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // الصور
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildImage(
                  'https://salestechstar.com/wp-content/uploads/2019/12/shopping-apps.jpg',
                  size.width * 0.35,
                ),
                SizedBox(width: size.width * 0.05),
                _buildImage(
                  'assets/images/shopping image.jpg',
                  size.width * 0.35,
                  isAsset: true,
                ),
              ],
            ),
            SizedBox(height: size.height * 0.03),

            // النص
            Text(
              'welcomeMessage'.tr(), // جاي من ملف الترجمة
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Suwannaphum',
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: size.height * 0.05),

            // الأزرار
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildButton(
                  context,
                  text: 'signUp'.tr(),
                  isFilled: true,
                  onTap: () => Navigator.pushNamed(context, '/signup'),
                ),
                SizedBox(width: size.width * 0.05),
                _buildButton(
                  context,
                  text: 'signIn'.tr(),
                  isFilled: false,
                  onTap: () => Navigator.pushNamed(context, '/signin'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(String path, double size, {bool isAsset = false}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: isAsset
          ? Image.asset(path, width: size, height: size, fit: BoxFit.cover)
          : Image.network(path, width: size, height: size, fit: BoxFit.cover),
    );
  }

  Widget _buildButton(
    BuildContext context, {
    required String text,
    required bool isFilled,
    required VoidCallback onTap,
  }) {
    return isFilled
        ? ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(text, style: const TextStyle(fontSize: 16)),
          )
        : OutlinedButton(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(text, style: const TextStyle(fontSize: 16)),
          );
  }
}
