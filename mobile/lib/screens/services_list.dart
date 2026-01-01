import 'package:flutter/material.dart';
import '../widgets/rounded_card.dart';
import '../services/api.dart';

class ServicesListScreen extends StatefulWidget {
  @override
  _ServicesListScreenState createState() => _ServicesListScreenState();
}

class _ServicesListScreenState extends State<ServicesListScreen> {
  List services = [];
  bool loading = true;

  @override
  void initState(){
    super.initState();
    _load();
  }

  void _load() async{
    final client = ApiClient(baseUrl: 'http://127.0.0.1:8000');
    final s = await client.getServices();
    setState(()=>services = s);
    setState(()=>loading=false);
  }

  void _book(Map svc) async{
    final client = ApiClient(baseUrl: 'http://127.0.0.1:8000');
    final res = await client.bookSession(svc['expert_id'] ?? 1, svc['id'], DateTime.now().toIso8601String());
    if(res!=null) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Booked: ${res['id']}')));
    else ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Booking failed')));
  }

  @override
  Widget build(BuildContext context){
    if(loading) return Scaffold(appBar: AppBar(title: Text('Services')), body: Center(child: CircularProgressIndicator()));
    return Scaffold(
      appBar: AppBar(title: Text('Services')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(children:[Expanded(child: TextField(decoration: InputDecoration(hintText: 'Keyword'))), SizedBox(width:8), Icon(Icons.filter_list)]),
            SizedBox(height:12),
            Expanded(child: ListView.builder(itemCount: services.length, itemBuilder:(ctx,i)=>RoundedCard(child: ListTile(
              title: Text(services[i]['title'] ?? 'Untitled'),
              subtitle: Text('${services[i]['duration_minutes'] ?? services[i]['duration'] ?? 60} mins'),
              trailing: ElevatedButton(onPressed: ()=>_book(services[i]), child: Text('Book')),
            ))))
          ],
        ),
      ),
    );
  }
}
