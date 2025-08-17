import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Common UI Widget'ları - Tekrar eden bileşenler
class CommonWidgets {
  
  /// Gradient Container - Arka plan için kullanılan gradient
  static Widget gradientContainer({required Widget child}) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            UIConstants.primaryBlue,
            UIConstants.lightBlue,
          ],
        ),
      ),
      child: child,
    );
  }
  
  /// Primary Button - Ana butonlar için
  static Widget primaryButton({
    required String text,
    required VoidCallback onPressed,
    bool isLoading = false,
    double? width,
  }) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: UIConstants.successGreen,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: UIConstants.paddingLarge,
            vertical: UIConstants.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: UIConstants.iconSmall,
                height: UIConstants.iconSmall,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(text, style: TextStyles.button),
      ),
    );
  }
  
  /// Secondary Button - İkincil butonlar için
  static Widget secondaryButton({
    required String text,
    required VoidCallback onPressed,
    bool isLoading = false,
    double? width,
  }) {
    return SizedBox(
      width: width,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(color: Colors.white, width: 2),
          padding: const EdgeInsets.symmetric(
            horizontal: UIConstants.paddingLarge,
            vertical: UIConstants.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: UIConstants.iconSmall,
                height: UIConstants.iconSmall,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(text, style: TextStyles.button),
      ),
    );
  }
  
  /// Error Dialog - Hata mesajları için
  static void showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusLarge),
        ),
        title: const Icon(
          Icons.error_outline,
          color: UIConstants.errorRed,
          size: UIConstants.iconLarge,
        ),
        content: Text(
          message,
          style: TextStyles.body,
          textAlign: TextAlign.center,
        ),
        actions: [
          primaryButton(
            text: 'Tamam',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
  
  /// Loading Widget - Yükleme göstergesi
  static Widget loadingWidget({String? text}) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
          if (text != null) ...[
            const SizedBox(height: UIConstants.paddingMedium),
            Text(
              text,
              style: TextStyles.subtitle,
            ),
          ],
        ],
      ),
    );
  }
  
  /// Custom Card - Kart widget'ları için temel yapı
  static Widget customCard({
    required Widget child,
    VoidCallback? onTap,
    Color? backgroundColor,
    double? elevation,
  }) {
    return Card(
      color: backgroundColor ?? Colors.white,
      elevation: elevation ?? 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(UIConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(UIConstants.paddingMedium),
          child: child,
        ),
      ),
    );
  }
}
