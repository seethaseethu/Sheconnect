import 'package:flutter/material.dart';
import '../widgets/rounded_card.dart';
import '../widgets/primary_button.dart';

class RoleSelectScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Choose role')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            RoundedCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
              Text('I am a client', style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height:8),
              Text('Find experts and learning programs'),
              SizedBox(height:12),
              PrimaryButton(text: 'Continue as User', onPressed: ()=>Navigator.pushNamed(context, '/home'))
            ])),
            SizedBox(height:12),
            RoundedCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
              Text('I am an expert', style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height:8),
              Text('Offer sessions and courses'),
              SizedBox(height:12),
              OutlinedButton(onPressed: ()=>Navigator.pushNamed(context, '/home'), child: Text('Continue as Expert'))
            ])),
          ],
        ),
      ),
    );
  }
}
