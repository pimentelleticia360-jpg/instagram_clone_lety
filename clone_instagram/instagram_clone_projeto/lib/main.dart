import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  runApp(const InstaCloneApp());
}

class InstaCloneApp extends StatelessWidget {
  const InstaCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const FeedPage(),
    );
  }
}

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      // 1. TOPO
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        toolbarHeight: 60,
        titleSpacing: 0,
        title: Image.asset('assets/topo.png', fit: BoxFit.cover, height: 60),
      ),
      // 2. MENU
      bottomNavigationBar: Container(
        height: 60,
        color: Colors.black,
        child: Image.asset('assets/menu.png', fit: BoxFit.cover),
      ),
      // 3. FEED
      body: ListView(
        children: [
          Image.asset('assets/stories.png', fit: BoxFit.cover),
          // Repete os posts
          for (int i = 0; i < 10; i++) const PostFake(),
        ],
      ),
    );
  }
}

class PostFake extends StatefulWidget {
  const PostFake({super.key});

  @override
  State<PostFake> createState() => _PostFakeState();
}

class _PostFakeState extends State<PostFake> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            // FOTO DE FUNDO
            Image.asset(
              'assets/post.png',
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Positioned(
              bottom: 68.6,
              left: 1.9,

              child: Container(
                width: 45,
                height: 45,

                alignment: Alignment.center,

                color: Colors.transparent,

                child: IconButton(
                  iconSize: 30,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),

                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,

                  icon: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    color: isLiked ? Colors.red : Colors.transparent,
                  ),
                  onPressed: () {
                    setState(() {
                      isLiked = !isLiked;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
      ],
    );
  }
}
