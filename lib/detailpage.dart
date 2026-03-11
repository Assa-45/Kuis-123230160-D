import 'package:flutter/material.dart';
import 'models/menu.dart';

class DetailPage extends StatefulWidget {
  final int mbgID;
  const DetailPage({super.key, required this.mbgID});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isLiked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.network(menuList[widget.mbgID].image, width: double.infinity, height: 300, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Card(
              color: Colors.white,
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(menuList[widget.mbgID].name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    Text('Total Like : ${menuList[widget.mbgID].totalLike} Likes', style: TextStyle(fontSize: 15, color: Colors.grey)),
                    Text(menuList[widget.mbgID].desc,style: TextStyle(fontSize: 16),),
                    SizedBox(height: 10),
                    Text("Review Terakhir :",style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text(menuList[widget.mbgID].lastReview, style: TextStyle(fontSize: 15),),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Tulis Review Baru', 
                        border: OutlineInputBorder()),
                    ),
                    ElevatedButton(
                      onPressed: () {}, 
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,        
                        foregroundColor: Colors.white,    
                        minimumSize: Size(double.infinity, 50), 
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5), 
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                      ),
                      child: Text('Upload Review')
                    )
                  ],
                ),
              ),
            ),
          ),
        ]
      ),
    );
  }
}