import 'package:flutter/material.dart';

class home_screen extends StatefulWidget {
  const home_screen({super.key});

  @override
  State<home_screen> createState() => _home_screenState();
}

class _home_screenState extends State<home_screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('widget'),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: const [
                TopRowWidget(),
                SizedBox(height: 15),
                MainRowWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MainRowWidget extends StatelessWidget {
  const MainRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            ColoredBox(color: Colors.black, child: SizedBox(height: 60, width: 60)),
            SizedBox(height: 15),
            ColoredBox(color: Colors.grey, child: SizedBox(height: 50, width: 50)),
            SizedBox(height: 15),
            ColoredBox(color: Colors.orange, child: SizedBox(height: 40, width: 40)),
            Divider(),
            AvatarRowWidget(),
          ],
        ),
      ],
    );
  }
}

class AvatarRowWidget extends StatelessWidget {
  const AvatarRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircleAvatar(
      backgroundColor: Colors.blueGrey,
      radius: 80,
      child: AvatarStackWidget(),
    );
  }
}

class AvatarStackWidget extends StatelessWidget {
  const AvatarStackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        ColoredBox(color: Colors.yellow, child: SizedBox(height: 90, width: 90)),
        ColoredBox(color: Colors.blue, child: SizedBox(height: 70, width: 70)),
        ColoredBox(color: Colors.green, child: SizedBox(height: 40, width: 40)),
      ],
    );
  }
}

class TopRowWidget extends StatelessWidget {
  const TopRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        ColoredBox(color: Colors.amber, child: SizedBox(height: 50, width: 50)),
        SizedBox(width: 10),
        Expanded(
          child: ColoredBox(color: Colors.red, child: SizedBox(height: 50)),
        ),
        SizedBox(width: 10),
        ColoredBox(color: Colors.brown, child: SizedBox(height: 50, width: 50)),
      ],
    );
  }
}