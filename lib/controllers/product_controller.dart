import 'package:get/get.dart';
import '../model/category.dart';
import '../model/product.dart';
import '../services/api_services.dart';

class ProductController extends GetxController {
  final ApiService _apiService = Get.find();

  final RxList<Product> mostPopularProducts = <Product>[].obs;
  final RxList<Product> topSaledProducts = <Product>[].obs;
  final RxList<Product> topSaled2Products = <Product>[].obs;
  final RxList<Category> categories = <Category>[].obs;
  final RxList<dynamic> allTimeFavBanners = <dynamic>[].obs;
  final Rxn<dynamic> lehengaBanner = Rxn<dynamic>();
  final Rxn<dynamic> breezyCottonBanner = Rxn<dynamic>();
  final Rxn<dynamic> friendlyFloralBanner = Rxn<dynamic>();


  final RxString mostPopularTitle = ''.obs;
  final RxString topSaledTitle = ''.obs;
  final RxString topSaled2Title = ''.obs;
  final RxString allTimeFavTitle = ''.obs;
  final RxString lehengaTitle = ''.obs;
  final RxString breezyCottonTitle = ''.obs;
  final RxString friendlyFloralTitle = ''.obs;


  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  final RxString selectedCategory = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading.value = true;
      final data = await _apiService.getFashionData();

      categories.value = (data['designs_by_arya']['categories'] as List)
          .map((e) => Category.fromJson(e))
          .toList();

      mostPopularProducts.value = (data['most_popular']['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
      mostPopularTitle.value = data['most_popular']['section_title'];

      topSaledProducts.value = (data['top_saled']['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
      topSaledTitle.value = data['top_saled']['section_title'];

      topSaled2Products.value = (data['top_saled_2']['products'] as List)
          .map((e) => Product.fromJson(e))
          .toList();
      topSaled2Title.value = data['top_saled_2']['section_title'];

      allTimeFavBanners.value = data['all_time_fav']['banners'];
      allTimeFavTitle.value = data['all_time_fav']['section_title'];

      lehengaBanner.value = data['lehenga']['banner'];
      lehengaTitle.value = data['lehenga']['section_title'];

      breezyCottonBanner.value = data['breezy_cotton']['banner'];
      breezyCottonTitle.value = data['breezy_cotton']['section_title'];

      friendlyFloralBanner.value = data['friendly_floral']['banner'];
      friendlyFloralTitle.value = data['friendly_floral']['section_title'];

    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void selectCategory(String categoryId) {
    if (selectedCategory.value == categoryId) {
      selectedCategory.value = '';
    } else {
      selectedCategory.value = categoryId;
    }
  }



  void toggleFavorite(String productId) {
    final lists = [mostPopularProducts, topSaledProducts, topSaled2Products];
    for (var list in lists) {
      final index = list.indexWhere((p) => p.id == productId);
      if (index != -1) {
        list[index].isFavorite = !list[index].isFavorite;
        list.refresh();
        return;
      }
    }
  }
}
