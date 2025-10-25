import 'package:flutter/material.dart';

class PageNavigator {
  BuildContext? context;
  PageNavigator({this.context});

  // Next page
  Future nextPage(Widget? nextpage, String? pageName) {
    return Navigator.of(context!).push(
      MaterialPageRoute(
        settings: RouteSettings(name: pageName),
        builder: (context) => nextpage!,
      ),
    );
  }

  // Next page only
  nextPageOnly(Widget? nextPage, String? pageName) {
    return Navigator.of(context!).pushReplacement(
      MaterialPageRoute(
        settings: RouteSettings(name: pageName),
        builder: (context) => nextPage!,
      ),
    );
  }

  //Previous page
  previousPage(Widget? previousPage, String? pageName) {
    return Navigator.of(context!).pop(
      MaterialPageRoute(
        settings: RouteSettings(name: pageName),
        builder: (context) => previousPage!,
      ),
    );
  }

  //Previous page only
  previousPageOnly(String? pageName) {
    return Navigator.of(context!).popUntil(ModalRoute.withName(pageName!));
  }

  //Just pop
  justPop() {
    return Navigator.of(context!).pop();
  }

  //pushReplacement
  nextReplace(Widget? nextPage, String? pageName) {
    return Navigator.pushAndRemoveUntil(
      context!,
      MaterialPageRoute(
        settings: RouteSettings(name: pageName),
        builder: (context) => nextPage!,
      ),
      (route) => false,
    );
  }
}
