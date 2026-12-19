import 'package:flutter/material.dart';
import 'package:mind_bloom/core/constants/constants.dart';
import 'package:mind_bloom/core/utility/sizeconfig.dart';
import 'package:mind_bloom/feature/themes/data/themes_model.dart';
import 'package:mind_bloom/feature/themes/presentation/themeprovider.dart';
import 'package:provider/provider.dart';

//TODO : handle when themes are null, apply for header text too.
//TODO : change alert dialog

class Themes extends StatefulWidget {
  const Themes({super.key});

  @override
  State<Themes> createState() => _ThemesState();
}

class _ThemesState extends State<Themes> {

  List<ThemeModel>? themes ;
  int? selectedindex;
  String? currentThemeid;
  final bool dialoagResult = false;
 bool showThemePrompt = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    selectedindex = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    SizeConfig.init(context);
    themes = context.watch<Themeprovider>().themeslist;
    currentThemeid = context.watch<Themeprovider>().curreThemeId;

    return Scaffold(
       backgroundColor: Color(0xFFF5F5F5),
        appBar: AppBar(
       backgroundColor: Color(0xFFF5F5F5),
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
        toolbarHeight: SizeConfig.screenheight * 0.07,
        leading: _buildBackButton()),
        body: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            _buildBody(),
            Positioned(
              left: 16,
              right: 16,
              bottom: 20,
              child:  _buildThemePrompt(),
    ),
          ]) ,
     );
   }

   //build back button
   Widget _buildBackButton(){
     return  GestureDetector(
          onTap: () {

            isCurrentTheme(selectedindex) ?
            Navigator.pop(context):
            _buildConfirmationDialog();

          },
          child: SizedBox(
            child: Card(
              margin: EdgeInsets.only(left: 15, top: 15, bottom: 4),
              child: Icon(Icons.chevron_left, size: 28,)),
           ),
      );
   }

   // build body content
   Widget _buildBody(){
    return SingleChildScrollView(
      physics: ClampingScrollPhysics(),
          child: Padding(
                  padding: const EdgeInsets.only(left: 12, right: 12, top: 28, bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderText( FontWeight.w600 , 20, 'Choose Your theme'),
                _buildHeaderText( FontWeight.normal, 14, 'set the mood for your affirmations'),
                 SizedBox(height: 30,),
                _buildThemesList(),
              ],
            ),
      ));
   }

   // build title and subtitle
   Widget _buildHeaderText(FontWeight weight, double fontSize, String text){
    return Text(
      text,
      textAlign: TextAlign.left,
      style: TextStyle( fontFamily: 'Poppins', fontSize: fontSize, fontWeight: weight),
    );
   }

  //build theme list
  Widget _buildThemesList(){
   return themes == null
   ? _buildLoader()
   : _buildThemeGrid();
  }

  //build theme grid
  Widget _buildThemeGrid() {
    return  GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8 ),
      itemCount: themes?.length,
      itemBuilder: (context, index) {
      return GestureDetector(
        onTap: () {
          if( !isCurrentTheme(index)) {
              setState(() {
                selectedindex = index;
                showThemePrompt = true;
              });
          }
        },
        child: Transform.scale(
          scale: (selectedindex == index &&  !isCurrentTheme(index) ) ? 0.94 : 1.0,
          child: Opacity(
            opacity:(selectedindex == index &&  !isCurrentTheme(index)) ? 0.8 : 1,
            child: _buildThemeCard( themes![index].imgUrl, themes![index].name, themes![index].id ))));
    });
  }

  // build theme card
  Widget _buildThemeCard( String imgurl, String themeName , String themeid) {
   return Container(
       decoration: BoxDecoration(
       borderRadius: BorderRadius.circular(20),
          boxShadow: [
              BoxShadow (
                color: Colors.black.withOpacity(0.12),
                blurRadius: 10,
                offset: const Offset(0, 5)),
          ]),
       child: _buildImageCard( imgurl, themeName, themeid));
    }

  //build image card
  Widget _buildImageCard( String imgurl, String themeName, String themeid ) {
   return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
           _buildImg(imgurl),
           _buildCardStyle(),
           currentThemeid ==  themeid ? _buildSelectedIcon() : Container(),
           _buildText(themeName)
            ]),
        );
  }

  // build check mark for current theme
  Widget _buildSelectedIcon(){
   return Align(
    alignment: Alignment.topRight,
     child: Padding(
       padding: const EdgeInsets.only(right: 8, top: 10),
       child: Icon(Icons.check_circle, color: Colors.white,),
     ),
   );
  }

  // build Gradient Overlay for card
  Widget _buildCardStyle() {
    return Positioned.fill(
        child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.withOpacity(0.65),
              Colors.transparent,
            ],
          ))));
  }

  //build Image
  Widget _buildImg( String img) {
    return Positioned.fill(
        child: Image.asset(
            img,fit: BoxFit.cover,
        ));
  }

  // build text
  Widget _buildText( String themeName) {
    return Positioned(
      left: 14, right: 14, bottom: 14,
        child: Text(
          themeName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
      )));
   }

  // build loader
  Widget _buildLoader() {
  return   Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      SizedBox(
        height: 28,
        width: 28,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>( Colors.pink.shade200)),
      ),
      SizedBox(height: 12),
      Text(
        "Loading positivity...",
        style: TextStyle(
          fontSize: 30,
          color: Colors.black,
        ),
      )
    ],
  ),
  );
  }

Widget _buildThemePrompt() {
  return AnimatedSlide(
    offset: showThemePrompt
        ? Offset.zero
        : const Offset(0, 1),
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeOut,
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Do you want to change the theme?',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                selectedindex = null;
                showThemePrompt = false;
              });
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<Themeprovider>().setTheme(
                themes![selectedindex!].id,
              );

              context.read<Themeprovider>().rearrangThemeList();

              Navigator.of(context).pushNamed(Constants.home);
            },
            child: const Text('Set'),
          ),
        ],
      ),
    ),
  );
}
   
   Future _buildConfirmationDialog() {
    return showDialog(
    context: context,
    builder: (context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      content: Text("Do you want to apply this theme?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pushNamed(Constants.home),
          child: Text("No"),
        ),
        ElevatedButton(
          onPressed: ()  {
            context.read<Themeprovider>().setTheme(themes?[selectedindex!].id);
            context.read<Themeprovider>().rearrangThemeList();
            Navigator.of(context).pushNamed(Constants.home);
          },
          child: Text("Yes"),
        ),
      ],
    );
  },
);
   }

  // cheecks whether selected theme from this list is same as current app theme
  bool isCurrentTheme ( int? index) {
    if(index == null) { // index null => no new theme selected from the list
      return true;
    }
    return currentThemeid == themes![index].id;
  }
}