import 'package:flutter/material.dart';

class myaccountView extends StatelessWidget {
  const myaccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Main content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 47),

                // User image with eclipse
                Stack(
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF898989),
                          width: 2,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 3,
                      top: 2,
                      child: ClipOval(
                        child: Image.asset(
                          "assets/userg.png", // replace with actual user image
                          width: 91,
                          height: 91,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),

                // Username and email
                Positioned(
                  left: 151,
                  top: 69,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Alice Eve",
                        style: TextStyle(
                          fontFamily: "Fira Sans",
                          fontWeight: FontWeight.w500,
                          fontSize: 32,
                          color: Color(0xFFFF5A5F),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "alice.eve@gmail.com",
                        style: TextStyle(
                          fontFamily: "Fira Sans",
                          fontWeight: FontWeight.w300,
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 140),

                const Text(
                  "My Account",
                  style: TextStyle(
                    fontFamily: "Fira Sans",
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 25),

                // Name field
                buildTextField("Name", "Alice Eve"),

                const SizedBox(height: 20),
                buildTextField("Email", "alice.eve@gmail.com"),
                const SizedBox(height: 20),
                buildTextField("Phone", "+1 561-230-0033"),
                const SizedBox(height: 20),
                buildTextField(
                  "Address",
                  "Alice Eve\n2074, Half and Half Drive\nHialeah, Florida - 33012\nPh: +1 561-230-0033",
                  height: 100,
                ),

                const SizedBox(height: 30),

                // Settings button
                GestureDetector(
                  onTap: () {
                    print("Settings clicked");
                  },
                  child: Container(
                    width: double.infinity,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3C3C3C),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF3C3C3C),
                        width: 2,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      "Settings",
                      style: TextStyle(
                        fontFamily: "Fira Sans",
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Cross button to go back
          Positioned(
            top: 49,
            right: 32,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFF3C3C3C), width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.close,
                  size: 32,
                  color: Color(0xFF3C3C3C),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reusable text field with label and edit icon
  Widget buildTextField(String label, String value, {double height = 43}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: "Fira Sans",
            fontWeight: FontWeight.w500,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 5),
        Container(
          width: 349,
          height: height,
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2F2),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontFamily: "Fira Sans",
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                ),
              ),
              const Icon(Icons.edit, size: 18, color: Color(0xFF898989)),
            ],
          ),
        ),
      ],
    );
  }
}
