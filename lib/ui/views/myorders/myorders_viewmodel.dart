import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '/app/app.locator.dart';
import '../../../app/app.router.dart';

class myordersViewModel extends BaseViewModel {
  final _navService = locator<NavigationService>();

  int? _selectedRating;
  int? get selectedRating => _selectedRating;

  /// 🔙 Back button action
  void onBackPressed() {
    _navService.back();
  }

  /// 🍔 Open sidebar
  void onHamburgerPressed() {
    _navService.navigateToSideBarView();
  }

  /// ⏮️ Pagination previous
  void goToPreviousPage() {
    // Add pagination logic if needed
  }

  /// ⏭️ Pagination next
  void goToNextPage() {
    // Add pagination logic if needed
  }

  /// 📄 Pagination page 1
  void goToPage1() {
    // Navigate or fetch data for Page 1
  }

  /// 📄 Pagination page 2
  void goToPage2() {
    // Navigate or fetch data for Page 2
  }

  /// ⭐ Open rating popup
  Future<void> openRatingDialog(BuildContext context) async {
    int? rating = await showDialog<int>(
      context: context,
      builder: (context) {
        int tempRating = _selectedRating ?? 0;
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Rate this item',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(
                      index < tempRating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                    ),
                    onPressed: () {
                      setState(() {
                        tempRating = index + 1;
                      });
                    },
                  );
                }),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(tempRating),
              child: const Text('Submit'),
            ),
          ],
        );
      },
    );

    if (rating != null) {
      _selectedRating = rating;
      notifyListeners();
    }
  }
}
