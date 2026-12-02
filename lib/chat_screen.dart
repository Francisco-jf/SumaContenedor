import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://tse3.mm.bing.net/th/id/OIP.IDCvK2KNvakqfEewVB0sgQHaEc?r=0&rs=1&pid=ImgDetMain&o=7&rm=3'),
          ), // CircleAvatar
        ), // Padding
        title: Text('Unibe'),
        centerTitle: true,
      ), // AppBar
      body: _ChatView(),
    ); // Scaffold
  }
}

class _ChatView extends StatelessWidget {
  const _ChatView();

  @override
  Widget build(BuildContext context) {
    const int itemCount = 20;
    // Suma de los índices del 0 al 19 (0 + 1 + 2 + ... + 19 = 190)
    final int totalIndices = List.generate(itemCount, (index) => index)
        .fold(0, (suma, numero) => suma + numero);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: itemCount,
                itemBuilder: (context, index) {
                  return Text('Indice....: $index');
                },
              ), // ListView.builder
            ), // Expanded
            Text('Total de índices: $totalIndices'),
          ],
        ), // Column
      ), // Padding
    ); // SafeArea
  }
}
