import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/Models/Categoriesnewsmode.dart';
import 'package:news_app/Models/Newschannelheadlinesmodel.dart';
import 'package:news_app/news_view_model/news%20view%20model.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:news_app/view/category.dart';

import '../Detailed Screen.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  String catergoryName='General';
  List<String> catergorieslist=[
    'General',
    'Entertainment',
    'Sports',
    'Health',

  ];
  Newsviewmodel newsviewmodel = Newsviewmodel();

  final  format=DateFormat('MMM dd,yyyy');
  @override
  Widget build(BuildContext context) {
    final height= MediaQuery.sizeOf(context).height*1;
    final width= MediaQuery.sizeOf(context).width*1;
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            height:height*.06 ,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: catergorieslist.length,
                itemBuilder: (context,index){
                return SizedBox(

                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: InkWell(
                      onTap: (){
                        catergoryName=catergorieslist[index];
                        setState(() {

                        });

                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal:10),
                        decoration: BoxDecoration(
                          color: catergoryName==catergorieslist[index] ?Colors.blue:Color(0xffBDBDBD),
                          borderRadius: BorderRadius.circular(30),
                          border: BoxBorder.all(
                            color: Colors.grey,
                          )

                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(child: Text(catergorieslist[index].toString(),style: GoogleFonts.inter(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 15
                          ),)),
                        ),
                      ),
                    ),
                  ),
                );

            }),
          ),
          Expanded(child:
          FutureBuilder<CategoriesNewsModel>(future: newsviewmodel.fetchcategories(catergoryName), builder: (context,snapshot){
            if(!snapshot.hasData){
              return Center(
                child: SpinKitFadingCircle(
                  size: 50,
                  color: Colors.blue,
                ),
              );

            }
            else{
              return ListView.builder(
                itemCount: snapshot.data!.articles!.length
                  ,
                  itemBuilder: (context,index){
                  DateTime datetime=DateTime.parse(snapshot.data!.articles![index].publishedAt.toString());
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: height*.3,

                    child: InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> DetailScreen(title: snapshot.data!.articles![index].title.toString(), image: snapshot.data!.articles![index].urlToImage.toString(), description: snapshot.data!.articles![index].description.toString(),date: format.format(datetime) , source: snapshot.data!.articles![index].source!.name.toString(),)));
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Container(

                              height: height*.3,
                              width: width*.4,

                                child: CachedNetworkImage(imageUrl: snapshot.data!.articles![index].urlToImage ?? 'https://i.pinimg.com/736x/98/87/27/988727c5dfa8182597fefdc3444698df.jpg',fit: BoxFit.cover,placeholder: (context,url)=>SpinKitThreeBounce(color: Colors.blue,size: 40,),
                                errorWidget: (context,url,error)=>Container(
                                  color: Colors.grey,
                                  child: Icon(Icons.image_not_supported_outlined),
                                ),)),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                              child: Container(
                                width: width*.5,
                                  child:Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(snapshot.data!.articles![index].title.toString(),style: GoogleFonts.poppins(color: Colors.black,fontWeight: FontWeight(600),fontSize: 17),maxLines: 6,overflow: TextOverflow.ellipsis,),
                                      Spacer(),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(child: Text(snapshot.data!.articles![index].source!.name.toString(),style: GoogleFonts.poppins(color: Colors.blue),overflow: TextOverflow.ellipsis,maxLines: 1,)),
                                          SizedBox(width: 5,),
                                          Text(format.format(datetime),style: GoogleFonts.poppins(color: Colors.blue),),
                                        ],
                                      )

                                    ],
                                  ),
                            ),
                            ),
                          ) ],
                      ),
                    ),
                  ),
                );
              });
            }

          }))
        ],
      ),
    );
  }
}
