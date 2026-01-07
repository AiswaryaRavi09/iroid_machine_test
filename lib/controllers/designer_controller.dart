import 'package:get/get.dart';

import '../model/designer.dart';
import '../services/api_services.dart';


class DesignerController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final designer = Rxn<Designer>();
  final loading = false.obs;
  final sectionTitle = ''.obs;

  @override
  void onInit() {
    loadDesigner();
    super.onInit();
  }

  Future<void> loadDesigner() async {
    loading.value = true;
    final data = await _apiService.getFashionData();
    designer.value = Designer.fromJson(data['tailor_near_you']['profile']);
    sectionTitle.value = data['designs_by_arya']['section_title'];
    loading.value = false;
  }
  void toggleFollow() {
    if (designer.value == null) return;

    final d = designer.value!;
    designer.value = Designer(
      name: d.name,
      designation: d.designation,
      imageUrl: d.imageUrl,
      hasFollowButton: d.hasFollowButton,
      hasLikeButton: d.hasLikeButton,
      hasShareButton: d.hasShareButton,
      viewMore: d.viewMore,
      isFollowing: !d.isFollowing,
    );
  }
}
