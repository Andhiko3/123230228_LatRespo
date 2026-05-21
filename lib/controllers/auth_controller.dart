import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {

  var isLoading = false.obs;

  Future<void> login(
    String username,
    String password,
  ) async {

    isLoading.value = true;

    await Future.delayed(
      const Duration(
        seconds: 2,
      ),
    );

    if (username == 'admin' &&
        password == '123') {

      SharedPreferences prefs =
          await SharedPreferences
              .getInstance();

      await prefs.setBool(
        'isLogin',
        true,
      );

      Get.offAllNamed(
        '/characters',
      );

      /// NOTIF LOGIN
      Get.snackbar(

        'Berhasil',
        'Login berhasil',

        backgroundColor:
            Colors.green,

        colorText:
            Colors.white,

        snackPosition:
            SnackPosition.TOP,

        duration:
            const Duration(
          seconds: 1,
        ),

        animationDuration:
            const Duration(
          milliseconds: 300,
        ),

        instantInit: true,

        isDismissible: true,
      );

    } else {

      /// NOTIF LOGIN GAGAL
      Get.snackbar(

        'Gagal',
        'Username atau password salah',

        backgroundColor:
            Colors.red,

        colorText:
            Colors.white,

        snackPosition:
            SnackPosition.TOP,

        duration:
            const Duration(
          seconds: 1,
        ),

        animationDuration:
            const Duration(
          milliseconds: 300,
        ),

        instantInit: true,

        isDismissible: true,
      );
    }

    isLoading.value = false;
  }

  Future<void> logout() async {

    SharedPreferences prefs =
        await SharedPreferences
            .getInstance();

    await prefs.clear();

    /// PINDAH HALAMAN
    Get.offAllNamed('/login');

    /// HAPUS SNACKBAR LAMA
    Get.closeAllSnackbars();

    /// NOTIF LOGOUT
    Get.snackbar(

      'Logout',
      'Berhasil logout',

      backgroundColor:
          Colors.red,

      colorText:
          Colors.white,

      snackPosition:
          SnackPosition.TOP,

      duration:
          const Duration(
        seconds: 1,
      ),

      animationDuration:
          const Duration(
        milliseconds: 300,
      ),

      instantInit: true,

      isDismissible: true,
    );
  }
}