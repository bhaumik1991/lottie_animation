import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lottie Animation'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Center(
        child: GestureDetector(
          onTap: (){
            isLiked = !isLiked;
            if(isLiked){
              animationController.forward();
            } else{
              animationController.reverse();
            }
          },
          child: Lottie.network(
              "https://lottie.host/42c4ad63-e623-49c8-af8f-44fe040430ba/gX5ncf7DxK.json",
            controller: animationController
          ),

        ),
      ),
    );
  }
}
