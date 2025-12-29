import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(8),
          bottomRight: Radius.circular(8),
        ),
        image: DecorationImage(
          image: NetworkImage(
            'https://lh3.googleusercontent.com/aida-public/AB6AXuA4ewIu9MFhR6seN80AFIG7gERufS0cvOWnG5HjfJWt-lrAFm8fZc9ApzMF836xa7KysO4iz4Mhb8vTifsfK7yteTeCJA3gUVIODWfpoT8QKJNPNfSGBWW31zcKw1KJZ7FWwFayUZT2XKdGt22EIwPPIPv6gaxFj8QwovaRUuRn7FQqrcTN-1lhp_LmpqGJxiEv3oVL6gNeIFCQwuZiyuZlQQmKtMtIwTbH6zD9toyQ2M0A9Klt_uP7-ReqnATl_ylW5ehnaA4zdoXo',
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
