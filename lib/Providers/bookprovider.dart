import 'package:flutter/foundation.dart';
import 'package:library_final/Models/bookmodel.dart';
import 'package:library_final/Services/bookservice.dart';

class Bookprovider extends ChangeNotifier {
  Books? datamodel;
  Books? searchmodel;
  Future<void> GetBooks() async {
    datamodel = await Bookservice.getbooks();
    notifyListeners();
  }

  Future<void>BookSearch({required String title}) async {
    if (title.trim()!="") {
      searchmodel = null;
      notifyListeners();
      searchmodel = await Bookservice.Search(title: title);
    } 
    else
    {
      searchmodel = null;
    }
    notifyListeners();
  }
}
