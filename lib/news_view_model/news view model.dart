

// ye class ik middlman k tor per kaam krti hai and ye connection provide krti  hai Ui and api se deta lene wali class k darmiyan

import 'package:news_app/Models/Categoriesnewsmode.dart';
import 'package:news_app/Models/Newschannelheadlinesmodel.dart';
import 'package:news_app/repository/news%20repository.dart';

class  Newsviewmodel{


  final _rep = NewsRepository();

  Future<NewsChannelHeadLinesModel> fetchnewschannelheadlineapi(String channelname) async{
    final response = await _rep.fetchnewschannelheadlineapi(channelname);
    return response;
  }
  Future<CategoriesNewsModel>fetchcategories(String categoryname)async{
    final response = await _rep.fetchcategories(categoryname);
    return response;
  }
}