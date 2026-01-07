import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../model/category.dart';
import '../model/designer.dart';
import '../model/product.dart';


class ApiService extends GetxService {
  static const String baseUrl =
      'https://stage-ncomfort.b4production.com/api';

  Map<String, dynamic>? _fashionData;

  Future<Map<String, dynamic>> _fetchFashionData() async {
    if (_fashionData != null) {
      return _fashionData!;
    }
    final response = await http.post(
      Uri.parse('$baseUrl/fashion'),
      headers: {'Content-Type': 'application/json'},
    );

    final decoded = json.decode(response.body);
    _fashionData = decoded['data'];
    return _fashionData!;
  }

  Future<Map<String, dynamic>> getFashionData() async {
    return await _fetchFashionData();
  }

  @Deprecated('Use getFashionData() instead. This method will be removed in a future version.')
  Future<Designer> getDesigner() async {
    final data = await _fetchFashionData();
    return Designer.fromJson(data['tailor_near_you']['profile']);
  }

  @Deprecated('Use getFashionData() instead. This method will be removed in a future version.')
  Future<List<Category>> getCategories() async {
    final data = await _fetchFashionData();
    return (data['designs_by_arya']['categories'] as List)
        .map((e) => Category.fromJson(e))
        .toList();
  }

  @Deprecated('Use getFashionData() instead. This method will be removed in a future version.')
  Future<List<Product>> getProducts() async {
    final data = await _fetchFashionData();
    final mostPopular = (data['most_popular']['products'] as List)
        .map((e) => Product.fromJson(e))
        .toList();
    final topSaled = (data['top_saled']['products'] as List)
        .map((e) => Product.fromJson(e))
        .toList();
    final topSaled2 = (data['top_saled_2']['products'] as List)
        .map((e) => Product.fromJson(e))
        .toList();
    return [...mostPopular, ...topSaled, ...topSaled2];
  }
}
