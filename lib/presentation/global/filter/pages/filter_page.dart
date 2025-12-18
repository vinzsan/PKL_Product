import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pkl_hummatech/presentation/global/filter/controllers/filter_controllers.dart';
import 'package:pkl_hummatech/presentation/global/filter/views/filter_views.dart';

class FilterPage extends GetView<FilterController> {
  const FilterPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    Get.put(FilterController());
    
    return const FilterView();
  }
}