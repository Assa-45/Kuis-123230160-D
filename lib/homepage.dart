import 'package:flutter/material.dart';
import 'models/menu.dart';
import 'detailpage.dart';

class HomePage extends StatefulWidget {
  final String userValue;
  const HomePage({super.key, required this.userValue});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 10),
        title: Text('Welcome, ${widget.userValue}!', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
        actions: [Icon(Icons.account_circle, size: 50)],
      ),
      body: Expanded(
            child: ListView.builder(
              itemCount: menuList.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(mbgID: menuList[index].id)));
                  },
                  child: Card(
                    margin: EdgeInsets.symmetric(horizontal: 30, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.network(menuList[index].image, width: double.infinity, height: 200, fit: BoxFit.cover),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(menuList[index].name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                              Text('Total Like : ${menuList[index].totalLike} Likes', style: TextStyle(fontSize: 14, color: Colors.grey),),
                              SizedBox(height: 10),
                              Text(menuList[index].desc, maxLines: 2, overflow: TextOverflow.ellipsis,),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
    );
  }
}