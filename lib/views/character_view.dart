import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/character_controller.dart';

class CharacterView extends StatelessWidget {

  CharacterView({super.key});

  final CharacterController controller =
      Get.put(CharacterController());

  final AuthController authController =
      Get.put(AuthController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF3F0FF),

      appBar: AppBar(

        elevation: 0,
        centerTitle: true,

        backgroundColor:
            Colors.deepPurple,

        foregroundColor:
            Colors.white,

        title: const Text(

          "Harry Potter",

          style: TextStyle(
            fontWeight:
                FontWeight.bold,
            fontSize: 24,
          ),
        ),

        actions: [

          /// SPELL PAGE
          IconButton(

            onPressed: () {

              Get.toNamed('/spells');
            },

            icon: const Icon(
              Icons.auto_fix_high_rounded,
            ),
          ),

          /// LOGOUT
          IconButton(

            onPressed: () {

              authController.logout();

              Get.snackbar(

                "Logout",
                "Berhasil logout",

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
                  seconds: 1,
                ),

                instantInit: true,

                isDismissible: true,

                forwardAnimationCurve:
                    Curves.linear,

                reverseAnimationCurve:
                    Curves.linear,
              );
            },

            icon: const Icon(
              Icons.logout_rounded,
            ),
          ),
        ],
      ),

      body: Column(

        children: [

          /// HEADER
          Container(

            width: double.infinity,

            padding:
                const EdgeInsets.all(
              24,
            ),

            decoration:
                const BoxDecoration(

              color: Colors.deepPurple,

              borderRadius:
                  BorderRadius.only(

                bottomLeft:
                    Radius.circular(35),

                bottomRight:
                    Radius.circular(35),
              ),
            ),

            child: const Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(

                  "Welcome Wizards ✨",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8),

                Text(

                  "Explore Harry Potter Characters",

                  style: TextStyle(
                    color:
                        Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          /// CHARACTER LIST
          Expanded(

            child: Obx(() {

              if (controller
                  .isLoading.value) {

                return const Center(
                  child:
                      CircularProgressIndicator(),
                );
              }

              return ListView.builder(

                cacheExtent: 9999,

                physics:
                    const BouncingScrollPhysics(),

                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 18,
                ),

                itemCount:
                    controller
                        .characters.length,

                itemBuilder:
                    (context, index) {

                  final character =
                      controller
                          .characters[index];

                  return GestureDetector(

                    onTap: () {

                      Get.toNamed(

                        '/character-detail',

                        arguments:
                            character,
                      );
                    },

                    child: Container(

                      margin:
                          const EdgeInsets.only(
                        bottom: 18,
                      ),

                      padding:
                          const EdgeInsets.all(
                        15,
                      ),

                      decoration:
                          BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(
                          28,
                        ),

                        boxShadow: [

                          BoxShadow(

                            color: Colors
                                .black
                                .withOpacity(
                              0.08,
                            ),

                            blurRadius: 10,

                            offset:
                                const Offset(
                              0,
                              4,
                            ),
                          ),
                        ],
                      ),

                      child: Row(

                        children: [

                          /// IMAGE
                          ClipRRect(

                            borderRadius:
                                BorderRadius.circular(
                              18,
                            ),

                            child:
                                Image.network(

                              character.image,

                              width: 75,
                              height: 75,

                              fit: BoxFit.cover,

                              filterQuality:
                                  FilterQuality.low,

                              gaplessPlayback:
                                  true,

                              loadingBuilder:
                                  (
                                    context,
                                    child,
                                    loadingProgress,
                                  ) {

                                if (loadingProgress ==
                                    null) {

                                  return child;
                                }

                                return Container(

                                  width: 75,
                                  height: 75,

                                  alignment:
                                      Alignment.center,

                                  child:
                                      const CircularProgressIndicator(
                                    strokeWidth:
                                        2,
                                  ),
                                );
                              },

                              errorBuilder:
                                  (
                                    context,
                                    error,
                                    stackTrace,
                                  ) {

                                return Container(

                                  width: 75,
                                  height: 75,

                                  color: Colors
                                      .grey
                                      .shade300,

                                  child:
                                      const Icon(
                                    Icons.person,
                                    size: 40,
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(
                            width: 16,
                          ),

                          /// TEXT
                          Expanded(

                            child: Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(

                                  character
                                      .fullName,

                                  style:
                                      const TextStyle(

                                    fontWeight:
                                        FontWeight
                                            .bold,

                                    fontSize:
                                        20,
                                  ),
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                Row(

                                  children: [

                                    const Icon(

                                      Icons
                                          .home_rounded,

                                      size: 18,

                                      color:
                                          Colors.deepPurple,
                                    ),

                                    const SizedBox(
                                      width: 6,
                                    ),

                                    Text(

                                      character
                                          .hogwartsHouse,

                                      style:
                                          TextStyle(

                                        color:
                                            Colors.grey
                                                .shade700,

                                        fontSize:
                                            16,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}