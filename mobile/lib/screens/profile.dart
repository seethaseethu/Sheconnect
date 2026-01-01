import 'package:flutter/material.dart';
import '../widgets/rounded_card.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Profile & Settings')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            RoundedCard(child: ListTile(leading: CircleAvatar(child: Icon(Icons.person)), title: Text('Your Name'), subtitle: Text('Member since 2025'))),
            SizedBox(height:12),
            RoundedCard(child: Column(children:[ListTile(title: Text('Account'), trailing: Icon(Icons.chevron_right)), ListTile(title: Text('Notifications'), trailing: Switch(value:true, onChanged: (_)=>{}))])),
            SizedBox(height:12),
            ElevatedButton(onPressed: ()=>ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Logged out (stub)'))), child: Text('Logout'))
          ],
        ),
      ),
    );
  }
}
