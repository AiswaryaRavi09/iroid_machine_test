import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iroid_machine_test/model/banner.dart' as model;
import 'package:iroid_machine_test/widgets/product_card.dart';
import '../controllers/designer_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/banner.dart';
import '../widgets/designer_header.dart';
import '../widgets/category_section.dart';
import '../widgets/section_title.dart';

class DesignerProfileScreen extends StatelessWidget {
  const DesignerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final designerCtrl = Get.find<DesignerController>();
    final productCtrl = Get.find<ProductController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (designerCtrl.loading.value || productCtrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final designer = designerCtrl.designer.value;
        if (designer == null) {
          return const Center(child: Text('No designer data'));
        }

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.42,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [

                      ///  Mandala Background Image
                      Image.asset(
                        'assets/images/mandala_bg.png', // your image
                        fit: BoxFit.cover,
                        color: Colors.black.withOpacity(0.25),
                        colorBlendMode: BlendMode.darken,
                      ),

                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFF3B1C4A), // dark purple top
                              Color(0xFF1E0E26), // mid dark
                              Colors.black,      // bottom black fade
                            ],
                            stops: [0.0, 0.55, 1.0],
                          ),
                        ),
                      ),


                      /// 3️⃣ Back Button
                      Positioned(
                        top: MediaQuery.of(context).padding.top + 8,
                        left: 16,
                        child: CircleAvatar(
                          backgroundColor: Colors.black38,
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () => Get.back(),
                          ),
                        ),
                      ),

                      /// 4️⃣ Designer Info (BOTTOM aligned)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: DesignerHeader(
                          name: designer.name,
                          title: designer.designation,
                          imageUrl: designer.imageUrl,
                          isFollowing: designer.isFollowing,
                          onFollowTap: designerCtrl.toggleFollow,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
                child: Text(
                  designerCtrl.sectionTitle.value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: CategorySection(),
            ),

            SliverToBoxAdapter(
              child: SectionTitle(title: productCtrl.mostPopularTitle.value),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    return ProductCard(
                      product: productCtrl.mostPopularProducts[index],
                    );
                  },
                  childCount: productCtrl.mostPopularProducts.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.65,
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 24),
                child: SectionTitle(title: productCtrl.allTimeFavTitle.value),
              ),
            ),

            SliverToBoxAdapter(
              child: BannerSection(
                banners: productCtrl.allTimeFavBanners
                    .map((e) => model.Banner.fromJson(e))
                    .toList(),
                height: 250,
                showPageIndicator: true,
              ),
            ),

            SliverToBoxAdapter(
              child: SectionTitle(title: productCtrl.topSaledTitle.value),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    return ProductCard(
                      product: productCtrl.topSaledProducts[index],
                    );
                  },
                  childCount: productCtrl.topSaledProducts.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.65,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: PromotionalBanner(
                  banner:
                  model.Banner.fromJson(productCtrl.lehengaBanner.value),
                  height: 300,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SectionTitle(title: productCtrl.breezyCottonTitle.value),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: PromotionalBanner(
                  banner: model.Banner.fromJson(
                      productCtrl.breezyCottonBanner.value),
                  height: 300,
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: SectionTitle(title: productCtrl.topSaled2Title.value),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    return ProductCard(
                      product: productCtrl.topSaled2Products[index],
                    );
                  },
                  childCount: productCtrl.topSaled2Products.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.65,
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: SectionTitle(title: productCtrl.friendlyFloralTitle.value),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: PromotionalBanner(
                  banner: model.Banner.fromJson(
                      productCtrl.friendlyFloralBanner.value),
                  height: 300,
                ),
              ),
            ),

            //BOTTOM PADDING
            const SliverToBoxAdapter(
              child: SizedBox(height: 32),
            ),
          ],
        );
      }),
    );
  }
}