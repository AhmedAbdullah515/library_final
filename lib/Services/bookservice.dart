import 'package:dio/dio.dart';
import 'package:library_final/Models/bookmodel.dart';

class Bookservice {
  static Dio dio = Dio();
  static Future<Books> getbooks() async 
  {
    try {
      Response response = await dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks",
      );
      return Books.fromjson(response.data);
    } on DioException catch (dioerror) 
    {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<Books> Search({required String title}) async 
  {
    try 
    {
      Response response = await dio.get
      (
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$title",
      );
      return Books.fromjson(response.data);
    } on DioException catch (dioerror) 
    {
      throw Exception(dioerror.message);
    } catch (othererror) 
    {
      throw Exception(othererror.toString());
    }
  }
}
