import 'package:flutter/material.dart';
import '../widgets/rounded_card.dart';

class HomeDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    // sample categories and featured experts
    final categories = ['Career','Legal','Finance','Wellness','Tech'];
    final featured = List.generate(3, (i)=>{'name':'Expert ${i+1}','skill':'Career Coach','rate':'$150/hr'});

    return Scaffold(
      appBar: AppBar(title: Text('SheConnect')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(decoration: InputDecoration(hintText: 'Search experts, topics...')),
            SizedBox(height:12),
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_,__)=>SizedBox(width:8),
                itemBuilder: (ctx,i)=>GestureDetector(
                  onTap: ()=>Navigator.pushNamed(context, '/services', arguments: {'category':categories[i]}),
                  child: Chip(label: Text(categories[i])),
                ),
              ),
            ),
            SizedBox(height:12),
            Align(alignment: Alignment.centerLeft, child: Text('Featured Experts', style: TextStyle(fontWeight: FontWeight.w600))),
            SizedBox(height:8),
            Expanded(
              child: ListView.builder(
                itemCount: featured.length,
                itemBuilder: (ctx,i)=>RoundedCard(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(featured[i]['name']![0])),
                    title: Text(featured[i]['name']!),
                    subtitle: Text(featured[i]['skill']! + ' • ' + featured[i]['rate']!),
                    trailing: IconButton(icon: Icon(Icons.chevron_right), onPressed: ()=>Navigator.pushNamed(context, '/expert', arguments: {'id':i+1})),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
