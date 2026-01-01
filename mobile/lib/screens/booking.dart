import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';
import '../widgets/rounded_card.dart';

class BookingScreen extends StatefulWidget {
  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? selected;
  String mode = 'online';

  @override
  Widget build(BuildContext context){
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    return Scaffold(
      appBar: AppBar(title: Text('Book session')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            RoundedCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
              Text('Choose date & time', style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height:8),
              ElevatedButton(onPressed: () async {
                final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime.now().add(Duration(days:365)));
                if(d!=null) setState(()=>selected=d);
              }, child: Text(selected==null? 'Pick date' : selected.toString())),
              SizedBox(height:12),
              Text('Mode'),
              Row(children:[Expanded(child: RadioListTile(value:'online', groupValue: mode, onChanged: (v)=>setState(()=>mode='online'), title: Text('Online'))), Expanded(child: RadioListTile(value:'inperson', groupValue: mode, onChanged: (v)=>setState(()=>mode='inperson'), title: Text('In person')))]),
              SizedBox(height:12),
              PrimaryButton(text: 'Continue to payment', onPressed: ()=>Navigator.pushNamed(context, '/payment', arguments: {'date': selected?.toIso8601String(), 'mode': mode}))
            ]))
          ],
        ),
      ),
    );
  }
}
