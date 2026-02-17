import 'package:flutter/material.dart';

class DialogUtils {
  static Future<void> showStatusDialog({
    required BuildContext context,
    required bool isSuccess,
    required String title,
    required String message,
    String? subTitle,
    String? secondaryButtonText,
    VoidCallback? onSecondaryButtonTap,
  }) async {
    // Define theme colors based on status
    final primaryColor = isSuccess
        ? const Color(0xFF0EBE7F)
        : const Color(0xFFFF4848);
    final bgColor = isSuccess
        ? const Color(0xFFE7F8F2)
        : const Color(0xFFFFEEEE);
    final icon = isSuccess
        ? Icons.thumb_up_alt_rounded
        : Icons.priority_high_rounded;

    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          contentPadding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Circular Icon Container
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: bgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: primaryColor, size: 70),
              ),
              const SizedBox(height: 32),

              // Title
              Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
                textAlign: TextAlign.center,
              ),

              if (subTitle != null) ...[
                const SizedBox(height: 8),
                Text(
                  subTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF677294),
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],

              const SizedBox(height: 24),

              // Description Message
              Text(
                message,
                style: const TextStyle(
                  color: Color(0xFF677294),
                  fontSize: 14,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              // Primary Action Button (Done/OK)
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    isSuccess ? 'Done' : 'Try Again',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              // Secondary Action Button (Optional)
              if (secondaryButtonText != null) ...[
                const SizedBox(height: 12),
                TextButton(
                  onPressed:
                      onSecondaryButtonTap ?? () => Navigator.of(context).pop(),
                  child: Text(
                    secondaryButtonText,
                    style: const TextStyle(
                      color: Color(0xFF677294),
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
} 
/////// for usage example:
// DialogUtils.showSuccess(
//   context: context,
//   title: "Thank You !",
//   subTitle: "Your Appointment Successful",
//   description: "You booked an appointment with Dr. Pediatrician Purpieson on February 21, at 02:00 PM",
//   actionText: "Edit your appointment",
// // );
// DialogUtils.showError(
//   context: context,
//   title: "Booking Failed",
//   description: "Please check your network connection and try again.",
//   onRetry: () => _handleBooking(), // Custom logic on retry
// );
