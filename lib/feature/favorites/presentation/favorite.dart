import 'package:flutter/material.dart';

class SavedList extends StatefulWidget {
  const SavedList({super.key});

  @override
  State<SavedList> createState() => _SavedListState();
}

class _SavedListState extends State<SavedList> {

  final List<String> bgImgUrl = ["assets/images/f3.png","assets/images/f6.jpeg","assets/images/f4.png"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: _buildBackbutton(),
      ),
      body: _buildBodyContent(),
    );
  }

  Widget _buildBodyContent() {
    return Padding(
     padding: EdgeInsets.only(left: 15, right: 15, top: 18),
      child: _buildQuoteList(),
    );
  }

  Widget _buildQuoteList() {
    return ListView.builder(
      itemCount: 4,
      itemBuilder: (context, index) {
       String bgImg =  getImage(index);
       return _buildQuoteCard(bgImg);
      }
    );
  }

  Widget _buildQuoteCard(String imgUrl){
   return Container(
    margin: EdgeInsets.only(bottom: 18 ),
    constraints: BoxConstraints(
      minHeight: 100
    ),
    decoration: BoxDecoration(
      image: DecorationImage(image: AssetImage(imgUrl),
      fit: BoxFit.cover),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: Colors.grey.shade300)
    ),
    child: _buildQuote(),
   );
  }

  Widget _buildQuote() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        "Every works will be there, in terms of success and there are ", 
        style: TextStyle(fontFamily: 'PlayFair', fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: 1.0),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildBackbutton(){
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
     child: SizedBox(
            child: Card(
               margin: EdgeInsets.only(left: 15, top: 15, bottom: 4),
              child: Icon(Icons.chevron_left, size: 28,)),
           ),
    );
  }

   getImage(int index) {
   return  bgImgUrl[index % bgImgUrl.length ];
  }
}