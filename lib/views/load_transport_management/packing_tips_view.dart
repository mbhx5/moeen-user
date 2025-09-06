import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../view_models/packing_tips_view_model.dart';

class PackingTipsView extends StackedView<PackingTipsViewModel> {
  const PackingTipsView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, PackingTipsViewModel viewModel, Widget? child) {
    final currentTip = viewModel.tipsList[viewModel.currentIndex];

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 24), // to balance close button
                  const Text(
                    'Tips for Packing Your Load Safely',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Image
              Image.asset(currentTip.imagePath, height: 150),

              const SizedBox(height: 16),

              // Title
              Text(
                currentTip.title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
              ),

              const SizedBox(height: 10),

              // Tips
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: currentTip.tips
                    .map((tip) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    tip,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ))
                    .toList(),
              ),

              const SizedBox(height: 20),

              // Bottom navigation indicator + arrow
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(viewModel.tipsList.length, (index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        width: index == viewModel.currentIndex ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: index == viewModel.currentIndex
                              ? Colors.green
                              : Colors.green.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  ElevatedButton(
                    onPressed: viewModel.nextTip,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(12),
                    ),
                    child: const Icon(Icons.arrow_forward, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  PackingTipsViewModel viewModelBuilder(BuildContext context) => PackingTipsViewModel();
}
