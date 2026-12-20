import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:mind_bloom/core/constants/constants.dart';
import 'package:mind_bloom/core/constants/imageurls.dart';
import 'package:mind_bloom/core/utility/sizeconfig.dart';
import 'package:mind_bloom/feature/affirmations/presentation/affirmation_provider.dart';
import 'package:mind_bloom/feature/themes/presentation/themeprovider.dart';
import 'package:mind_bloom/feature/themes/presentation/themes.dart';
import 'package:mind_bloom/screens/homscreendomain.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class Homesscreen extends StatefulWidget {
  const Homesscreen({super.key});

  @override
  State<Homesscreen> createState() => _HomesscreenState();
}

class _HomesscreenState extends State<Homesscreen> {

  final GlobalKey shareKey = GlobalKey();
  bool isSharingMode = false;
  bool isQuoteSaved = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    SizeConfig.init(context);
    
    final themeprovider = context.watch<Themeprovider>();
    final currentThemeData = themeprovider.currentTheme;
    final quoteProvider = context.watch<AffirmationProvider>();

    if (themeprovider.isloading || quoteProvider.isloading || currentThemeData == null || isSharingMode) {
      return Center(child: CircularProgressIndicator());
    }
    
    return  SafeArea(
      child: Scaffold(
        body:
     
         RepaintBoundary(
          key: shareKey,
           child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image:  AssetImage( currentThemeData.imgUrl))),
              child: Padding(
                padding: const EdgeInsets.only(left:
                  20, top: 40, right: 25, bottom: 45),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                 !isSharingMode ?  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _buildActionButtons(icon: Icons.notifications),
                      SizedBox( width: 20,),
                      _buildActionButtons(icon: Icons.palette_sharp, action: navigateThemePage),
                    ],
                  ) : SizedBox(),
                  buildQuoteCard(quoteProvider.dailyQuote!.quote),
                  !isSharingMode ?   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildActionButtons(icon: Icons.ios_share, iconSize: 29, action: shareQuote),
                      SizedBox(width: 22,),
                      _buildActionButtons( isImage: true, imgUrl:Imageurls.favIcon, action: navigateToFav),
                    ],
                  ) : SizedBox()
                ]),
              ) ,
                   ),
         )  ,
      ),
    );
  }

  Widget buildQuoteCard(String text){
  return ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: BackdropFilter(
       filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: Container(
        height: SizeConfig.screenheight * 0.5,
        width: SizeConfig.screenwidth * 0.7,
        decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all( color: Colors.white.withValues(alpha:  0.2)),
              gradient: LinearGradient(
                  colors: [
                       Colors.white.withValues(alpha:  0.25),
                       Colors.white.withValues(alpha:  0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
        ),
        child: _buildQuote(text)
      ),
    ),
  );
  }

  Widget _buildQuote(String? quote) {
    return Wrap(
           runAlignment: WrapAlignment.center,
           alignment: WrapAlignment.center,
           verticalDirection: VerticalDirection.up,
          children: [
           Icon(Icons.format_quote, color: Colors.white,),
            Padding(
              padding:  EdgeInsets.only( left: 12.0, right: 12),
              child: Text(quote ?? Constants.defaultQuote,
                 textAlign: TextAlign.center, 
               style: TextStyle(fontSize: 22, 
              color: Colors.white,   fontFamily: 'Poppins', fontWeight: FontWeight.w700,),),
            ),
           Icon(Icons.format_quote, color: Colors.white,),
          ],
    );
  }
  
  // build action buttons
  Widget _buildActionButtons(
    { IconData? icon, double iconSize = 34, bool isImage = false, String? imgUrl, VoidCallback? action } ) {
   return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: InkWell(
          onTap: action,
          child: Container(
            height: 58,
            width: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.2),
              border: Border.all(
                color: Colors.white.withValues(alpha:  0.3))),
              child: isImage 
                   ? _buildFavouriteIcon(imgUrl!)
                   : Icon(icon , color: Colors.white, size: iconSize,)
          ),
        ),
      ),
    );
  }

  Widget _buildFavouriteIcon( String imgUrl){
    return AnimatedScale(
    scale: isQuoteSaved ? 0.90 : 0.60,
    duration: const Duration(milliseconds: 100),
    curve: Curves.easeOut,
      child: Padding(
              padding: const EdgeInsets.all(8.0),
              child:  isQuoteSaved 
                      ? Image.asset(imgUrl)
                      :  Icon(Icons.favorite , color: Colors.white, size: 34,)),
      );
  }

  shareQuote() async {

    setState(() {
      isSharingMode = true;
    });
     // await Future.delayed(Duration(milliseconds: 100));
     final file = await captureImage(shareKey);

  setState(() {
    isSharingMode = false;
  });

  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path)],
      text: 'You needed this today 🤍\nGet daily quotes in the app'
    ),
  );
  }

  navigateThemePage() {
    return Navigator.push(context,
       MaterialPageRoute(
         builder: (context) => Themes())
    );
  }

  navigateToFav() {
     
     setState(() {
       isQuoteSaved = !isQuoteSaved;
     });

    // return Navigator.push(context,
    //    MaterialPageRoute(
    //      builder: (context) => SavedList())
    // );
  }

}
