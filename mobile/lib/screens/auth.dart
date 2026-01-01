import 'package:flutter/material.dart';
import '../widgets/rounded_card.dart';
import '../widgets/primary_button.dart';
import '../theme.dart';

class AuthScreen extends StatefulWidget {
  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _emailCtrl = TextEditingController();
  final _pwCtrl = TextEditingController();
  bool _loading = false;

  void _signup(){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Signup (stub)')));
  }

  void _login() async {
    final client = ApiClient(baseUrl: 'http://127.0.0.1:8000');
    setState(()=>_loading=true);
    final ok = await client.login(_emailCtrl.text.trim(), _pwCtrl.text.trim());
    setState(()=>_loading=false);
    if(ok){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Logged in')));
      Navigator.pushReplacementNamed(context, '/home');
    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed')));
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 24),
              Text('Welcome to SheConnect', style: Theme.of(context).textTheme.headline5),
              SizedBox(height: 16),
              RoundedCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(controller: _emailCtrl, decoration: InputDecoration(hintText: 'Email')),
                    SizedBox(height: 8),
                    TextFormField(controller: _pwCtrl, decoration: InputDecoration(hintText: 'Password'), obscureText: true),
                    SizedBox(height: 12),
                    PrimaryButton(text: 'Login', onPressed: _login),
                    SizedBox(height: 8),
                    OutlinedButton(onPressed: _signup, child: Text('Create account')),
                    SizedBox(height: 12),
                    ElevatedButton.icon(onPressed: (){}, icon: Icon(Icons.login), label: Text('Continue with Google'))
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
