import 'package:flutter/material.dart';
import '../widgets/rounded_card.dart';
import '../widgets/primary_button.dart';

class ExpertProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final id = args!=null ? args['id'] : 1;

    return Scaffold(
      appBar: AppBar(title: Text('Expert Profile')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            RoundedCard(
              child: Row(children:[
                CircleAvatar(radius:36, child: Icon(Icons.person)),
                SizedBox(width:12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
                  Text('Expert Name', style: TextStyle(fontWeight: FontWeight.w600)),
                  Text('10 years • Career Coach'),
                  SizedBox(height:8),
                  Wrap(spacing:6, children:[Chip(label: Text('Career')), Chip(label: Text('Interview'))])
                ]))
              ])
            ),
            SizedBox(height:12),
            RoundedCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
              Text('Available slots', style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height:8),
              Wrap(spacing:8, children: List.generate(6, (i)=>OutlinedButton(onPressed: ()=>Navigator.pushNamed(context,'/book',arguments:{'slot':i}), child: Text('Jan ${i+2} 10:00'))))
            ])),
            SizedBox(height:12),
            PrimaryButton(text: 'Book a session', onPressed: ()=>Navigator.pushNamed(context, '/book', arguments: {'expert_id': id}))
          ],
        ),
      ),
    );
  }
}
