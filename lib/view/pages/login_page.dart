import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/auth_controller.dart';
import '../../routes/app_routes.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    const Color warnaIFcoy = Color(0xFF0166FF);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.shopping_bag, size: 100, color: warnaIFcoy),
                const SizedBox(height: 16),
                const Text(
                  'TOKO WOWO',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: warnaIFcoy,
                  ),
                ),
                const SizedBox(height: 40),

                TextField(
                  controller: authController.usernameController,
                  style: const TextStyle(color: warnaIFcoy),
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    labelStyle: TextStyle(color: warnaIFcoy),
                    prefixIcon: Icon(Icons.person, color: warnaIFcoy),
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: warnaIFcoy),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: warnaIFcoy, width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                Obx(
                  () => TextField(
                    controller: authController.passwordController,
                    obscureText: true,
                    style: const TextStyle(color: warnaIFcoy),
                    decoration: InputDecoration(
                      labelText: 'Password',
                      labelStyle: const TextStyle(color: warnaIFcoy),
                      prefixIcon: const Icon(Icons.lock, color: warnaIFcoy),
                      border: const OutlineInputBorder(),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: warnaIFcoy),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: warnaIFcoy, width: 2),
                      ),
                      errorText: authController.isLoginFailed.value
                          ? 'username atau password salah'
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: warnaIFcoy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      authController.login();
                    },
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
