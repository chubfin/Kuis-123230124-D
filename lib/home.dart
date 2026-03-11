import 'package:flutter/material.dart';
import 'detail.dart';
import 'model/menu_model.dart';

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // List filteredmenu = menuList;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyActions: false,
        title: Text("Welcome, ${widget.username}"),
        backgroundColor: Colors.pink,
        ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.8), 
          itemCount: menuList.length,
          itemBuilder: (context, index){
            final menu = menuList[index];
            // return
            return Card(

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              
              child: InkWell(
                borderRadius: .circular(15),

                onTap: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context)=> DetailPage(
                        menuIndex: index,
                      ),
                    ),
                  );
                },

                child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //IMAGE
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(15)
                    ),
                  child: Image.network(
                    menu.image,
                    width: double.infinity,
                    height: 140,
                    fit: BoxFit.cover,
                  ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(10),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          menu.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold
                          ),
                        ),

                        Text(
                          "Jumlah likes : ${menuList[index].totalLike}",
                          style: TextStyle(fontSize: 12),
                        ),
                        
                        Text(
                          menu.desc,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13
                          ),
                        )
                      ],
                    ),
                    )

                ],
              )
              ),

            );
          }),
        ),
    );
    // return const Placeholder();
  }
}



