import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/spell_controller.dart';

class FavoriteSpellsView extends StatelessWidget {

  FavoriteSpellsView({super.key});

  final SpellController controller =
      Get.find<SpellController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF3F0FF),

      appBar: AppBar(

        title: const Text(
          'Favorite Spells',
        ),

        backgroundColor:
            Colors.white,

        foregroundColor:
            Colors.black,

        elevation: 0,
      ),

      body: Obx(() {

        if (controller
            .favorites.isEmpty) {

          return const Center(

            child: Text(

              'Belum ada favorite',

              style: TextStyle(
                fontSize: 16,
              ),
            ),
          );
        }

        return ListView.builder(

          padding:
              const EdgeInsets.all(
            12,
          ),

          itemCount:
              controller
                  .favorites.length,

          itemBuilder:
              (context, index) {

            final spell =
                controller
                    .favorites[index];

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

                boxShadow: [

                  BoxShadow(

                    color: Colors.black
                        .withOpacity(
                      0.05,
                    ),

                    blurRadius: 5,

                    offset:
                        const Offset(
                      0,
                      3,
                    ),
                  ),
                ],
              ),

              child: Row(

                children: [

                  const Icon(
                    Icons.menu_book,
                    color:
                        Colors.deepPurple,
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

                          spell['spell'],

                          style:
                              const TextStyle(

                            fontWeight:
                                FontWeight
                                    .bold,

                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(
                          height: 4,
                        ),

                        Text(

                          spell['use'],

                          style:
                              const TextStyle(
                            color:
                                Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(

                    onPressed: () async {

                      controller
                          .removeFavorite(
                        spell['spell'],
                      );

                      Get.snackbar(

                        "Dihapus!",

                        "${spell['spell']} berhasil dihapus dari favorit",

                        backgroundColor:
                            Colors.red,

                        colorText:
                            Colors.white,

                        snackPosition:
                            SnackPosition.TOP,

                        /// DURASI NOTIF
                        duration:
                            const Duration(
                          seconds: 2,
                        ),

                        /// ANIMASI HALUS
                        animationDuration:
                            const Duration(
                          milliseconds:
                              500,
                        ),

                        margin:
                            const EdgeInsets.all(
                          12,
                        ),

                        borderRadius:
                            12,

                        instantInit:
                            false,

                        isDismissible:
                            true,

                        forwardAnimationCurve:
                            Curves.easeOutBack,

                        reverseAnimationCurve:
                            Curves.easeIn,
                      );
                    },

                    icon: const Icon(

                      Icons.delete,

                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}