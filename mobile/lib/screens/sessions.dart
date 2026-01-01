import 'package:flutter/material.dart';
import '../widgets/rounded_card.dart';

class SessionsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    final sessions = List.generate(4, (i)=>{'id':i+1,'title':'Session ${i+1}','date':'Jan ${i+2}'});
    return Scaffold(
      appBar: AppBar(title: Text('My sessions')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(itemCount: sessions.length, itemBuilder:(ctx,i)=>RoundedCard(child: ListTile(
          title: Text(sessions[i]['title']!),
          subtitle: Text(sessions[i]['date']!),
          trailing: Text('Requested')
        )))
      ),
    );
  }
}
