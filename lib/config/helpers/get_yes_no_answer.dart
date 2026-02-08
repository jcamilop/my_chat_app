

import 'package:dio/dio.dart';
import 'package:my_chat_app/config/models/yes_no_model.dart';

class GetYesNoAnswer {

  final _dio = Dio();

Future<YesNoModel>getAnswer()async{
  final response = await _dio.get('https://yesno.wtf/api');


  return YesNoModel.fromJson(response.data);
    

}
}