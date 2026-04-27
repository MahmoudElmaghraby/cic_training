import 'package:flutter/material.dart';

class AddToCartButton extends StatefulWidget {
  const AddToCartButton({super.key});

  @override
  State<AddToCartButton> createState() => _AddToCartButtonState();
}

class _AddToCartButtonState extends State<AddToCartButton> {
  // 1. المتغير اللي بيتحكم في حالة الزرار
  bool isAdded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector( // يفضل GestureDetector هنا عشان الـ AnimatedContainer
      onTap: () {
        // 2. تغيير الحالة جوه setState
        setState(() {
          isAdded = !isAdded;
        });
      },
      // 3. تحويل Container لـ AnimatedContainer
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300), // مدة الحركة
        curve: Curves.easeInOut, // نعومة الحركة
        padding: const EdgeInsets.all(16),
        // العرض بيتغير عشان يدي تأثير إنه بيكش ويتحول لـ Pill shape
        width: isAdded ? 180 : 300,
        decoration: BoxDecoration(
          // تغيير الخلفية للأخضر لما ينضاف
          color: isAdded ? Colors.green : Colors.transparent,
          // تغيير لون الحدود
          border: Border.all(
            color: isAdded ? Colors.green : Colors.red,
            width: 2,
          ),
          // تغيير شكل الحواف من فوق بس لـ دوران كامل
          borderRadius: isAdded
              ? BorderRadius.circular(40)
              : const BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // تغيير النص بناءً على الحالة
            Text(
                isAdded ? 'Added' : 'Add to cart',
                style: TextStyle(
                  fontSize: 25,
                  color: isAdded ? Colors.white : Colors.red, // اللون بيتغير للأبيض
                  fontWeight: FontWeight.bold,
                )
            ),
            const SizedBox(width: 15),
            // تغيير الأيقونة
            Icon(
              isAdded ? Icons.check_circle : Icons.shopping_cart,
              color: isAdded ? Colors.white : Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}