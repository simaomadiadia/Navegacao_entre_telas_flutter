
import 'package:flutter/material.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        appBar: AppBar(
          title: Text("Home"),
          backgroundColor: Colors.green,
        ),
        body: Container(
          child: Column(
            children: [
              Text("Seja bem vindo a pagina Home"),
            ],
          ),
        ),
      );
  }
}

