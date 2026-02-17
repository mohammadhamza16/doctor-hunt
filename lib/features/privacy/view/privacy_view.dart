import 'package:doctor_hunt/features/privacy/components/index.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFE6F7FF), Color(0xFFFFFFFF), Color(0xFFE6FFF2)],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PrivacyHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),
                      const Text(
                        'Doctor Hunt Apps Privacy Policy',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF677294),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const BodyText(
                        text:
                            'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words believable. It is a long established fact that reader will distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a morelt is a long established fact that reader will distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more',
                      ),
                      const SizedBox(height: 24),
                      const BulletItem(
                        text:
                            'The standard chunk of lorem Ipsum used since 1500s is reproduced below for those interested.',
                      ),
                      const BulletItem(
                        text:
                            'Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum. The point of using.',
                      ),
                      const BulletItem(
                        text:
                            'Lorem Ipsum is that it has a morelt is a long established fact that reader will distracted.',
                      ),
                      const BulletItem(
                        text:
                            'The point of using Lorem Ipsum is that it has a morelt is a long established fact that reader will distracted.',
                      ),
                      const SizedBox(height: 24),
                      const BodyText(
                        text:
                            'It is a long established fact that reader distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a morelt is a long established.',
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
