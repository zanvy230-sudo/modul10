import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/modules/home/controllers/home_controller.dart';
import 'package:flutter_crud_api/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:flutter_crud_api/app/utils/app_color.dart';
import 'package:flutter_crud_api/app/utils/routes.dart';
import 'package:flutter_crud_api/app/widgets/auto_load.dart';
import 'package:flutter_crud_api/app/widgets/no_data.dart';
import 'package:flutter_crud_api/app/widgets/loading_widget.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) => AutoLoad(
        onInit: () async {
          await controller.loadPost();
        },
        child: Scaffold(
          extendBody: true,
          body: controller.homeScreen == false
              ? ListView(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 36,
                  ),
                  children: [
                    const SizedBox(height: 16),
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              ClipOval(
                                child: Container(
                                  width: 42,
                                  height: 42,
                                  child: Image.network(
                                    // ✅ Fix: null-safe untuk name
                                    "https://ui-avatars.com/api/?name=${controller.box.read('name') ?? 'User'}/",
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    // ✅ Fix: null-safe untuk name
                                    "Halo, ${controller.box.read('name') ?? 'User'}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    // ✅ Fix: null-safe untuk email
                                    controller.box.read('email') ?? '-',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontFamily: 'poppins',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed: () => controller.logout(),
                            child: const Text("Logout"),
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.primarySoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                const Text(
                                  "Jumlah Post",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  "${controller.posts?.items?.length.toString() ?? '0'}",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Postingan Terbaru",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        TextButton(
                          onPressed: () => Get.toNamed(Routes.ALL_POST),
                          child: const Text("tampilkan semua"),
                          style: TextButton.styleFrom(
                            backgroundColor: AppColor.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // ✅ Fix: null-safe untuk posts
                    (controller.posts?.status ?? 0) == 200
                        ? ListView.separated(
                            itemCount: controller.posts!.items!.length > 3
                                ? 3
                                : controller.posts!.items!.length,
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: 16),
                            itemBuilder: (context, index) {
                              var postData = controller.posts!.items![index];
                              return InkWell(
                                onTap: () => {
                                  Get.toNamed(
                                    Routes.DETAIL_POST,
                                    arguments: {
                                      "id": "${postData.id}",
                                      "title": "${postData.title}",
                                      "content": "${postData.content}",
                                    },
                                  ),
                                },
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      width: 1,
                                      color: AppColor.primaryExtraSoft,
                                    ),
                                  ),
                                  padding: const EdgeInsets.only(
                                    left: 24,
                                    top: 20,
                                    right: 29,
                                    bottom: 20,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            postData.title ?? ' ',
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                          Text(
                                            postData.content ?? ' ',
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                        : NoData(),
                  ],
                )
              : NoData(),
          floatingActionButton: FloatingActionButton(
            onPressed: () => Get.toNamed(Routes.ADD_POST),
            child: const Icon(Icons.add),
            backgroundColor: AppColor.primary,
          ),
        ),
      ),
    );
  }
}
