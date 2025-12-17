import 'package:dio/dio.dart';
import 'package:flutter_application_1/modal/Bai10product.dart';

class Api {
  Future<List<Produc>> getAllProduct() async {
    var dio= Dio();
  var response =  await dio.request('https://fakestoreapi.com/products');
  List<Produc> ls=[];
  if(response.statusCode == 200){
    List data = response.data;
    ls= data.map((X)=>Produc.fromJson(X)).toList();
    print(response.data);
  }
  else{
    print('Chiu roi fren oi');
  }
  return ls;
  }
}

var apii = Api();