// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';
// import 'signup_viewmodel.dart';
// import 'package:google_fonts/google_fonts.dart';

// class SignUpView extends StackedView<SignUpViewModel> {
//   const SignUpView({super.key});

//   Widget _socialButton(String assetPath, VoidCallback onTap) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         width: 90,
//         height: 56,
//         decoration: BoxDecoration(
//           color: const Color(
//             0xFFDEDEDE,
//           ), // ✅ use color instead of filled/fillColor
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Center(child: Image.asset(assetPath, height: 28)),
//       ),
//     );
//   }

//   @override
//   Widget builder(
//     BuildContext context,
//     SignUpViewModel viewModel,
//     Widget? child,
//   ) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Top row: Back button + ReBuy
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Back button
//                     Container(
//                       width: 46,
//                       height: 46,
//                       decoration: BoxDecoration(
//                         border: Border.all(color: const Color(0xFF555555)),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: IconButton(
//                         icon: const Icon(Icons.arrow_back, size: 24),
//                         onPressed: viewModel.onBackPressed,
//                       ),
//                     ),

//                     // ReBuy text
//                     Text(
//                       "ReBuy",
//                       style: GoogleFonts.dosis(
//                         fontWeight: FontWeight.w800,
//                         fontSize: 32,
//                         height: 1.0, // line-height: 100%
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 60),

//                 // Heading: Sign up
//                 Text(
//                   "Sign up",
//                   style: GoogleFonts.dosis(
//                     fontWeight: FontWeight.w800,
//                     fontSize: 48,
//                     height: 1.0,
//                   ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Sub heading
//                 Text(
//                   "Sign up with one of the following options",
//                   style: const TextStyle(
//                     fontFamily: 'Arial',
//                     fontWeight: FontWeight.w400,
//                     fontSize: 14,
//                     height: 1.0,
//                   ),
//                 ),
//                 const SizedBox(height: 24),

//                 Row(
//                   children: const [
//                     Expanded(child: Divider(thickness: 1)),
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 8),
//                       child: Text(
//                         "or",
//                         style: TextStyle(
//                           fontFamily: 'Arial',
//                           fontSize: 14,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ),
//                     ),
//                     Expanded(child: Divider(thickness: 1)),
//                   ],
//                 ),

//                 // Row of 3 buttons
//                 // Social Buttons Row
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     _socialButton(
//                       "assets/Google.png",
//                       viewModel.onGoogleSignUp,
//                     ),
//                     _socialButton(
//                       "assets/Twitter.png",
//                       viewModel.onTwitterSignUp,
//                     ),
//                     _socialButton("assets/Apple.png", viewModel.onAppleSignUp),
//                   ],
//                 ),

//                 const SizedBox(height: 32),

//                 // Name, Email, Password fields
//                 TextField(
//                   decoration: InputDecoration(
//                     filled: true,
//                     fillColor: const Color(0xFFDEDEDE),
//                     hintText: "Name",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 14,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 TextField(
//                   decoration: InputDecoration(
//                     filled: true,
//                     fillColor: const Color(0xFFDEDEDE),
//                     hintText: "Email",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 14,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 TextField(
//                   decoration: InputDecoration(
//                     filled: true,
//                     fillColor: const Color(0xFFDEDEDE),
//                     hintText: "Password",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 14,
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 24),

//                 // Gradient button
//                 GestureDetector(
//                   onTap: viewModel.onCreateAccount,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         begin: Alignment.centerLeft,
//                         end: Alignment.centerRight,
//                         colors: [
//                           Color(0xFFFF5A5F), // #FF5A5F
//                           Color(0xFFC1839F), // #C1839F
//                         ],
//                       ),
//                       borderRadius: BorderRadius.all(Radius.circular(12)),
//                     ),
//                     child: const Center(
//                       child: Text(
//                         "Create Account",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 16),

//                 // Already have account
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Already have an account? "),
//                     GestureDetector(
//                       onTap: viewModel.onLoginPressed,
//                       child: ShaderMask(
//                         shaderCallback: (bounds) =>
//                             const LinearGradient(
//                               colors: [Color(0xFFFF5A5F), Color(0xFFC1839F)],
//                             ).createShader(
//                               Rect.fromLTWH(0, 0, bounds.width, bounds.height),
//                             ),
//                         child: const Text(
//                           "Log in",
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 14,
//                             color: Colors
//                                 .white, // Required, will be overridden by shader
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   SignUpViewModel viewModelBuilder(BuildContext context) => SignUpViewModel();
// }

// class _SocialCircleButton extends StatelessWidget {
//   final IconData asset; // in real app, replace with Image.asset for logos
//   final VoidCallback onTap;

//   const _SocialCircleButton({required this.asset, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         width: 90,
//         height: 56,
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.grey.shade400),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Icon(asset, size: 28),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'signup_viewmodel.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpView extends StackedView<SignUpViewModel> {
  const SignUpView({super.key});

  @override
  Widget builder(
    BuildContext context,
    SignUpViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row: Back button + ReBuy
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF555555)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, size: 24),
                        onPressed: viewModel.onBackPressed,
                      ),
                    ),
                    Text(
                      "ReBuy",
                      style: GoogleFonts.dosis(
                        fontWeight: FontWeight.w800,
                        fontSize: 32,
                        height: 1.0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 60),

                // Heading
                Text(
                  "Sign up",
                  style: GoogleFonts.dosis(
                    fontWeight: FontWeight.w800,
                    fontSize: 48,
                    height: 1.0,
                  ),
                ),
                const SizedBox(height: 16),

                // Subheading
                Text(
                  "Sign up with one of the following options",
                  style: const TextStyle(
                    fontFamily: 'Arial',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    height: 1.0,
                  ),
                ),
                const SizedBox(height: 24),

                Row(
                  children: const [
                    Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "or",
                        style: TextStyle(
                          fontFamily: 'Arial',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),

                const SizedBox(height: 16),

                // Social buttons row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _socialButton(
                      "assets/Google.png",
                      viewModel.onGoogleSignUp,
                    ),
                    _socialButton(
                      "assets/Twitter.png",
                      viewModel.onTwitterSignUp,
                    ),
                    _socialButton("assets/Apple.png", viewModel.onAppleSignUp),
                  ],
                ),

                const SizedBox(height: 32),

                // Name, Email, Password fields with controllers
                TextField(
                  controller: viewModel.nameController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFFDEDEDE),
                    hintText: "Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: viewModel.emailController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFFDEDEDE),
                    hintText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: viewModel.passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xFFDEDEDE),
                    hintText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Create Account button with loading indicator
                GestureDetector(
                  onTap: viewModel.isBusy
                      ? null
                      : () => viewModel.createAccount(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [Color(0xFFFF5A5F), Color(0xFFC1839F)],
                      ),
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                    ),
                    child: Center(
                      child: viewModel.isBusy
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Create Account",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Already have account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account? "),
                    GestureDetector(
                      onTap: viewModel.onLoginPressed,
                      child: ShaderMask(
                        shaderCallback: (bounds) =>
                            const LinearGradient(
                              colors: [Color(0xFFFF5A5F), Color(0xFFC1839F)],
                            ).createShader(
                              Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                            ),
                        child: const Text(
                          "Log in",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  SignUpViewModel viewModelBuilder(BuildContext context) => SignUpViewModel();

  Widget _socialButton(String assetPath, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 90,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFFDEDEDE),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: Image.asset(assetPath, height: 28)),
      ),
    );
  }
}
