


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/Models/Categoriesnewsmode.dart';

import 'package:news_app/Models/Newschannelheadlinesmodel.dart';

class NewsRepository{


  Future<CategoriesNewsModel> fetchcategories(String categoryname) async{
    String curl='https://newsapi.org/v2/everything?q=$categoryname&apiKey=463e37238ace4ac4af5e35218a891193';
    final response = await http.get(Uri.parse(curl));
    if(response.statusCode==200){
      var data= jsonDecode(response.body.toString());
      return CategoriesNewsModel.fromJson(data);
    }
    else{
      throw Exception('error');
    }
  }

  Future<NewsChannelHeadLinesModel> fetchnewschannelheadlineapi(String channelname) async{
    String url = 'https://newsapi.org/v2/top-headlines?sources=$channelname&apiKey=463e37238ace4ac4af5e35218a891193';
    final response = await http.get(Uri.parse(url));
    var data= jsonDecode(response.body.toString());
    if(response.statusCode==200){
      return NewsChannelHeadLinesModel.fromJson(data);
    }
    else{
      throw Exception('error');
    }
  }
}