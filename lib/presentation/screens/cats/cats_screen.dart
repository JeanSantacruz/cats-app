import 'package:flutter/material.dart';
import 'package:cats_app/domain/entities/cat_entity.dart';
import 'package:cats_app/presentation/provider/cats_provider.dart';
import 'package:cats_app/presentation/screens/cats/cat_detail.dart';
import 'package:provider/provider.dart';

class CatsScreen extends StatelessWidget{
  const CatsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final catsProvider = context.watch<CatsProvider>();
    int length = catsProvider.catsList.length;
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(title: Center(child: Text(style: TextStyle(fontSize: 25, color: const Color.fromARGB(255, 19, 18, 18)),'Cats Screen'))),
      body: Center(
        child: catsProvider.isLoading? CircularProgressIndicator():Column(
          children: [
            SearchBar(),
            SizedBox(
              height: size.height*0.01,
            ),
            Container(
              height: size.height*0.79,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: length,
                itemBuilder: ((context, index) {
                  final CatEntity cat = catsProvider.catsList[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (BuildContext context) => CatDetail(cat: cat,))
                      );
                    },
                    child: ListTile(
                      
                      leading: CircleAvatar(backgroundImage:  NetworkImage('${cat.url}'), radius: 50,),
                      title: Text('${cat.name}'),
                      subtitle: Text('${cat.origin}'),
                      trailing: IconButton(icon: Icon(Icons.favorite), onPressed: () {
                        //todo agregar a lista favoritos
                      },),
                    ),
                  );
                })
              ),
            ),
          ],
        ),
      )
    );
  }
}


