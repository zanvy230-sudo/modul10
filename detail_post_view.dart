import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/modules/detail_post/controllers/detail_post_controller.dart';
import 'package:flutter_crud_api/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_crud_api/app/utils/app_color.dart';
import 'package:flutter_crud_api/app/utils/routes.dart';
import 'package:flutter_crud_api/app/widgets/custom_input.dart';

class DetailPostView extends GetView<DetailPostController> {
  const DetailPostView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detail Todo',
          style: TextStyle(color: AppColor.secondary, fontSize: 14),
        ),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: SvgPicture.asset('assets/icons/arrow-left.svg'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.toNamed(Routes.EDIT_POST, arguments: controller.argsData);
            },
            child: const Text('Edit'),
            style: TextButton.styleFrom(backgroundColor: AppColor.primary),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: 1,
            color: AppColor.secondaryExtraSoft,
          ),
        ),
      ),
      body: ListView(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        children: [
          CustomInput(
            controller: controller.titleC,
            label: 'Nama Post',
            hint: 'Berita Terkini',
            disabled: true,
          ),
          CustomInput(
            controller: controller.contentC,
            label: 'Kontent Post',
            hint: 'Ini contoh content post',
            disabled: true,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              controller.deletePost();
            },
            child: const Text(
              'Delete post',
              style: TextStyle(fontSize: 16, fontFamily: 'poppins'),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.warning,
              padding: const EdgeInsets.symmetric(vertical: 18),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
