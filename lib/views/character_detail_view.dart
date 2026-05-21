import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/character_model.dart';

class CharacterDetailView extends StatelessWidget {

  CharacterDetailView({super.key});

  final CharacterModel character =
      Get.arguments;

  Widget itemDetail(
    String title,
    String value,
  ) {

    return Container(

      margin:
          const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.05),

            blurRadius: 8,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(

            "$title : ",

            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          Expanded(

            child: Text(

              value.isEmpty
                  ? "-"
                  : value,

              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF3F0FF),

      appBar: AppBar(

        backgroundColor:
            Colors.deepPurple,

        foregroundColor: Colors.white,

        centerTitle: true,

        title: Text(
          character.fullName,
        ),
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

            /// IMAGE
            Center(

              child: ClipRRect(

                borderRadius:
                    BorderRadius.circular(25),

                child: Image.network(

                  character.image,

                  height: 300,
                  width: 220,

                  fit: BoxFit.cover,

                  errorBuilder:
                      (
                        context,
                        error,
                        stackTrace,
                      ) {

                    return Container(

                      height: 300,
                      width: 220,

                      color:
                          Colors.grey.shade300,

                      child: const Icon(
                        Icons.person,
                        size: 100,
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

            itemDetail(
              "Full Name",
              character.fullName,
            ),

            itemDetail(
              "Nickname",
              character.nickname,
            ),

            itemDetail(
              "House",
              character.hogwartsHouse,
            ),

            itemDetail(
              "Interpreted By",
              character.interpretedBy,
            ),

            itemDetail(
              "Birthdate",
              character.birthdate,
            ),
          ],
        ),
      ),
    );
  }
}