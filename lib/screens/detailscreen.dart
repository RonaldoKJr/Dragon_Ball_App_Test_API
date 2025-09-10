import 'package:cached_network_image/cached_network_image.dart';
import 'package:dragon_ball_app/models/character.dart';
import 'package:flutter/material.dart';

class Detailscreen extends StatefulWidget {
  final Character character;
  const Detailscreen({super.key, required this.character});

  @override
  State<Detailscreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<Detailscreen> {
  @override
  Widget build(BuildContext context) {
    final character = widget.character;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          character.name,
          style: const TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: const Color.fromARGB(255, 228, 172, 16),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 320,
                child: Hero(
                  tag: 'character_${character.id}',
                  child: CachedNetworkImage(
                    imageUrl: character.image.isEmpty
                        ? character.image
                        : 'https://placehold.co/600x400?text=No%20Image',
                    fit: BoxFit.contain,
                    placeholder: (context, url) => const SizedBox(
                      height: 320,
                      child: Center(child: CircularProgressIndicator(),),
                    ),
                    errorWidget: (context, url, error) => const SizedBox(
                      height: 320,
                      child: Center(child: Icon(Icons.error, size: 48),),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                character.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold
                ),
              ),

              const SizedBox(height: 6),
              Text(
                'ID : ${character.id}',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}
