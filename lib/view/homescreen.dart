import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/Detailed%20Screen.dart';
import 'package:news_app/Models/Newschannelheadlinesmodel.dart';
import 'package:news_app/news_view_model/news%20view%20model.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:news_app/view/category.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../Models/Categoriesnewsmode.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

//enums are fixed lisst
enum FilterList { newsweek, arynews, cnn, aljazeeraenglish }

class _HomescreenState extends State<Homescreen> {
  FilterList? selectedMenue;

  final format = DateFormat('MMM dd,yyyy');
  String catergoryName = 'General';
  String name = 'cnn';
  Newsviewmodel newsviewmodel = Newsviewmodel();
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 1;
    final width = MediaQuery.sizeOf(context).width * 1;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
          PopupMenuButton(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            icon: Icon(Icons.more_vert_outlined),
            iconSize: 40,
            elevation: 8,

            initialValue: selectedMenue,
            onSelected: (FilterList item) {
              if (FilterList.aljazeeraenglish.name == item.name) {
                name = 'al-jazeera-english';
              }
              if (FilterList.arynews.name == item.name) {
                name = 'ary-news';
              }
              if (FilterList.cnn.name == item.name) {
                name = 'cnn';
              }
              if (FilterList.newsweek.name == item.name) {
                name = 'newsweek';
              }
              setState(() {});
            },

            // itemBuilder: (BuildContext context) => <PopupMenuEntry<FilterList>>[
            //   PopupMenuItem(child: Text('ARY News',style: GoogleFonts.inter(fontWeight: FontWeight(600),color: Colors.black,fontSize: 15),), value: FilterList.arynews),
            //   PopupMenuItem(
            //     child: Text('AL JAZEERA',style: GoogleFonts.inter(fontWeight: FontWeight(600),color: Colors.black,fontSize: 15),),
            //     value: FilterList.aljazeeraenglish,
            //   ),
            //   PopupMenuItem(
            //     child: Text('NewsWeek',style: GoogleFonts.inter(fontWeight: FontWeight(600),color: Colors.black,fontSize: 15),),
            //     value: FilterList.newsweek,
            //   ),
            //   PopupMenuItem(child: Text('CNN',style: GoogleFonts.inter(fontWeight: FontWeight(600),color: Colors.black,fontSize: 15),), value: FilterList.cnn),
            // ],
            itemBuilder: (BuildContext context) => <PopupMenuEntry<FilterList>>[
              PopupMenuItem<FilterList>(
                value: FilterList.newsweek,
                child: Row(
                  children: [
                    Icon(
                      Icons.newspaper_rounded,
                      color: selectedMenue == FilterList.newsweek
                          ? Colors.blue
                          : Colors.grey.shade600,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'NewsWeek',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: selectedMenue == FilterList.newsweek
                            ? FontWeight.bold
                            : FontWeight.w500,
                        color: selectedMenue == FilterList.newsweek
                            ? Colors.blue
                            : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              const PopupMenuDivider(),

              PopupMenuItem<FilterList>(
                value: FilterList.arynews,
                child: Row(
                  children: [
                    Icon(
                      Icons.live_tv_rounded,
                      color: selectedMenue == FilterList.arynews
                          ? Colors.blue
                          : Colors.grey.shade600,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'ARY News',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: selectedMenue == FilterList.arynews
                            ? FontWeight.bold
                            : FontWeight.w500,
                        color: selectedMenue == FilterList.arynews
                            ? Colors.blue
                            : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              const PopupMenuDivider(),

              PopupMenuItem<FilterList>(
                value: FilterList.cnn,
                child: Row(
                  children: [
                    Icon(
                      Icons.tv_rounded,
                      color: selectedMenue == FilterList.cnn
                          ? Colors.blue
                          : Colors.grey.shade600,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'CNN News',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: selectedMenue == FilterList.cnn
                            ? FontWeight.bold
                            : FontWeight.w500,
                        color: selectedMenue == FilterList.cnn
                            ? Colors.blue
                            : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              const PopupMenuDivider(),

              PopupMenuItem<FilterList>(
                value: FilterList.aljazeeraenglish,
                child: Row(
                  children: [
                    Icon(
                      Icons.language_rounded,
                      color: selectedMenue == FilterList.aljazeeraenglish
                          ? Colors.blue
                          : Colors.grey.shade600,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Al Jazeera',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: selectedMenue == FilterList.aljazeeraenglish
                            ? FontWeight.bold
                            : FontWeight.w500,
                        color: selectedMenue == FilterList.aljazeeraenglish
                            ? Colors.blue
                            : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Categories()),
            );
          },
          icon: Image(
            image: AssetImage('images/category.png'),
            height: 30,
            width: 30,
          ),
        ),
        backgroundColor: Colors.white,
        title: Center(
          child: 
            SvgPicture.asset('images/apx.svg')
        ),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image(
                  image: name == 'cnn'
                      ? NetworkImage(
                          'https://i.pinimg.com/1200x/a5/cc/f1/a5ccf1d2876427f5687e7a73c227412f.jpg',
                        )
                      : name == 'al-jazeera-english'
                      ? NetworkImage(
                          'https://i.pinimg.com/736x/05/6b/67/056b67c7d8ac7c98dca1c9a656189efa.jpg',
                        )
                      : name == 'ary-news'
                      ? NetworkImage(
                          'https://i.pinimg.com/736x/3f/7e/c7/3f7ec7813ee27c16fbec82040189982d.jpg',
                        )
                      : name == 'newsweek'
                      ? NetworkImage(
                    'https://i.pinimg.com/736x/ec/95/41/ec95418b0aa822b13e5af53baf0f91b4.jpg',
                  )
                      : NetworkImage(
                          'https://i.pinimg.com/736x/5a/f3/12/5af312bd3ebb3a67d92bc1e266065d30.jpg',
                        ),
                  height: 40,
                  width: 40,
                ),
                Text(
                  name == 'cnn'
                      ? 'CNN'
                      : name == 'ary-news'
                      ? 'ARY NEWS'
                      : name == 'al-jazeera-english'
                      ? 'AL JAZEERA'
                      : name == 'newsweek'
                      ? 'NewsWeek'
                      : '',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight(600),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: height * .6,
            width: width * 1,
            child: FutureBuilder<NewsChannelHeadLinesModel>(
              future: newsviewmodel.fetchnewschannelheadlineapi(name),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(
                    child: SpinKitThreeBounce(size: 40, color: Colors.blue),
                  );
                } else {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: snapshot.data!.articles!.length,
                    itemBuilder: (context, index) {
                      DateTime datatime = DateTime.parse(
                        snapshot.data!.articles![index].publishedAt.toString(),
                      );
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.04,
                          vertical: height * 0.02,
                        ),
                        child: SizedBox(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                child: ClipRRect(
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        snapshot
                                            .data!
                                            .articles![index]
                                            .urlToImage ??
                                        'https://i.pinimg.com/1200x/e9/4e/1c/e94e1c5218c2a0ecb06c2fed98b52c9d.jpg',
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => spinkit2,
                                    errorWidget: (context, url, error) =>
                                        Image.network(
                                          'https://i.pinimg.com/1200x/e9/4e/1c/e94e1c5218c2a0ecb06c2fed98b52c9d.jpg',
                                        ),
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                height: height * 0.6,
                                width: width * 0.9,
                              ),
                              Positioned(
                                bottom: 10,
                                child: InkWell(
                                 onTap: (){
                                   Navigator.push(context, MaterialPageRoute(builder: (context)=> DetailScreen(title: snapshot.data!.articles![index].title.toString(), image: snapshot.data!.articles![index].urlToImage.toString(), description: snapshot.data!.articles![index].description.toString(),date: format.format(datatime) , source: snapshot.data!.articles![index].source!.name.toString(),)));
                                 },
                                  child: Card(
                                    elevation: 5,

                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.all(10),
                                      alignment: Alignment.bottomCenter,
                                      height: height * 0.3,
                                      width: width * 0.7,
                                      child: Column(
                                        children: [
                                          Container(
                                            child: Text(
                                              snapshot
                                                  .data!
                                                  .articles![index]
                                                  .title
                                                  .toString(),

                                              style: GoogleFonts.poppins(
                                                fontSize: 17,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              maxLines: 3,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Spacer(),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                snapshot
                                                    .data!
                                                    .articles![index]
                                                    .source!
                                                    .name
                                                    .toString(),
                                                style: GoogleFonts.poppins(
                                                  color: Colors.blue,
                                                  fontSize: 12,
                                                ),
                                              ),
                                              Text(
                                                format.format(datatime),
                                                style: GoogleFonts.poppins(
                                                  color: Colors.blue,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FutureBuilder<CategoriesNewsModel>(
              future: newsviewmodel.fetchcategories(catergoryName),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(
                    child: SpinKitFadingCircle(size: 50, color: Colors.blue),
                  );
                } else {
                  return ListView.builder(
                    itemCount: snapshot.data!.articles!.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    itemBuilder: (context, index) {
                      DateTime datetime = DateTime.parse(
                        snapshot.data!.articles![index].publishedAt.toString(),
                      );
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: height * .3,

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
                                    height: height * .3,
                                    width: width * .4,

                                    child: CachedNetworkImage(
                                      imageUrl:
                                          snapshot
                                              .data!
                                              .articles![index]
                                              .urlToImage ??
                                          'https://i.pinimg.com/736x/98/87/27/988727c5dfa8182597fefdc3444698df.jpg',
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) =>
                                          SpinKitThreeBounce(
                                            color: Colors.blue,
                                            size: 40,
                                          ),
                                      errorWidget: (context, url, error) =>
                                          Container(
                                            color: Colors.grey,
                                            child: Icon(
                                              Icons.image_not_supported_outlined,
                                            ),
                                          ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    child: Container(
                                      width: width * .5,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            snapshot.data!.articles![index].title
                                                .toString(),
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight(600),
                                              fontSize: 17,
                                            ),
                                            maxLines: 6,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          Spacer(),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  snapshot
                                                      .data!
                                                      .articles![index]
                                                      .source!
                                                      .name
                                                      .toString(),
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.blue,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                ),
                                              ),
                                              SizedBox(width: 5),
                                              Text(
                                                format.format(datetime),
                                                style: GoogleFonts.poppins(
                                                  color: Colors.blue,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

final spinkit2 = SpinKitFadingCircle(color: Colors.blue, size: 50);
