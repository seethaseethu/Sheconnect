import 'package:flutter/material.dart';
import '../widgets/rounded_card.dart';

class PaymentConfirmationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    return Scaffold(
      appBar: AppBar(title: Text('Payment confirmed')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            RoundedCard(child: Column(children:[
              Icon(Icons.check_circle, color: Colors.green, size: 64),
              SizedBox(height:8),
              Text('Payment success', style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height:8),
              Text('Your session is confirmed.')
            ])),
            SizedBox(height:12),
            ElevatedButton(onPressed: ()=>Navigator.pushNamed(context, '/sessions'), child: Text('Go to my sessions'))
          ],
        ),
      ),
    );
  }
}
