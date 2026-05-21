import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/spell_controller.dart';

class SpellsView extends StatelessWidget {

  SpellsView({super.key});

  final SpellController controller =
      Get.put(SpellController());

  final AuthController authController =
      Get.put(AuthController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF3F0FF),

      appBar: AppBar(

        title: const Text(
          "Harry Potter Spells",
        ),

        backgroundColor: Colors.white,

        foregroundColor: Colors.black,

        elevation: 0,

        actions: [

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

                /// SNACKBAR CEPAT
                duration:
                    const Duration(
                  seconds: 1,
                ),

                animationDuration:
                    const Duration(
                  seconds: 1,
                ),
              );
            },

            icon: const Icon(
              Icons.logout,
            ),
          ),
        ],
      ),

      /// FAVORITE BUTTON
      floatingActionButton:
          Padding(

        padding: const EdgeInsets.only(
          bottom: 75,
        ),

        child: FloatingActionButton(

          backgroundColor: Colors.white,

          onPressed: () {

            Get.toNamed(
              '/favorite-spells',
            );
          },

          child: const Icon(
            Icons.favorite,
            color: Colors.red,
          ),
        ),
      ),

      body: Obx(() {

        if (controller.isLoading.value) {

          return const Center(
            child:
                CircularProgressIndicator(),
          );
        }

        return Column(

          children: [

            /// LIST SPELL
            Expanded(

              child: ListView.builder(

                padding:
                    const EdgeInsets.all(
                  12,
                ),

                itemCount:
                    controller.spells.length,

                itemBuilder:
                    (context, index) {

                  final spell =
                      controller
                          .spells[index];

                  return Obx(() {

                    final isFavorite =
                        controller
                            .favorites
                            .any(
                      (item) =>
                          item['spell'] ==
                          spell.spell,
                    );

                    return Container(

                      margin:
                          const EdgeInsets.only(
                        bottom: 12,
                      ),

                      padding:
                          const EdgeInsets.all(
                        12,
                      ),

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(
                          12,
                        ),
                      ),

                      child: Row(

                        children: [

                          const Icon(
                            Icons.menu_book,
                            size: 18,
                          ),

                          const SizedBox(
                            width: 12,
                          ),

                          Expanded(

                            child: Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(

                                  spell.spell,

                                  style:
                                      const TextStyle(
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),

                                const SizedBox(
                                  height: 4,
                                ),

                                Text(

                                  spell.use,

                                  style:
                                      const TextStyle(
                                    fontSize: 12,
                                    color:
                                        Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          IconButton(

                            onPressed: () {

                              controller
                                  .toggleFavorite(
                                spell,
                              );

                              if (isFavorite) {

                                Get.snackbar(

                                  "Dihapus!",

                                  "${spell.spell} Berhasil dihapus dari daftar favorit!",

                                  backgroundColor:
                                      Colors.red,

                                  colorText:
                                      Colors.white,

                                  snackPosition:
                                      SnackPosition
                                          .TOP,

                                  /// SNACKBAR CEPAT
                                  duration:
                                      const Duration(
                                    seconds: 1,
                                  ),

                                  animationDuration:
                                      const Duration(
                                    milliseconds:
                                        300,
                                  ),
                                );

                              } else {

                                Get.snackbar(

                                  "Ditambahkan!",

                                  "${spell.spell} Berhasil ditambahkan ke daftar favorit!",

                                  backgroundColor:
                                      Colors.green,

                                  colorText:
                                      Colors.white,

                                  snackPosition:
                                      SnackPosition
                                          .TOP,

                                  /// SNACKBAR CEPAT
                                  duration:
                                      const Duration(
                                    seconds: 1,
                                  ),

                                  animationDuration:
                                      const Duration(
                                    milliseconds:
                                        300,
                                  ),
                                );
                              }
                            },

                            icon: Icon(

                              isFavorite
                                  ? Icons.favorite
                                  : Icons
                                      .favorite_border,

                              color: isFavorite
                                  ? Colors.red
                                  : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    );
                  });
                },
              ),
            ),

            /// BUTTON CHARACTER
            Padding(

              padding:
                  const EdgeInsets.all(12),

              child: SizedBox(

                width: double.infinity,
                height: 50,

                child: ElevatedButton(

                  style:
                      ElevatedButton.styleFrom(

                    backgroundColor:
                        Colors.white,

                    foregroundColor:
                        Colors.deepPurple,

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(
                        25,
                      ),
                    ),
                  ),

                  onPressed: () {

                    Get.back();
                  },

                  child: const Text(
                    "Characters",
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}