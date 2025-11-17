import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'food_search_screen.dart';
import 'meal_analysis_screen.dart';
import '../fitness_app_theme.dart';

class FoodLoggingModal extends StatelessWidget {
  const FoodLoggingModal({Key? key}) : super(key: key);

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return const FoodLoggingModal();
      },
    );
  }

  Future<void> _openFoodSearch(BuildContext context) async {
    Navigator.pop(context); // Close bottom sheet
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FoodSearchScreen(mealType: 'breakfast'),
      ),
    );
  }

  Future<void> _openBarcodeScanner(BuildContext context) async {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Barcode scanner feature coming soon!'),
        backgroundColor: Color(0xFF4A90E2),
      ),
    );
  }

  Future<void> _openVoiceLog(BuildContext context) async {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Voice logging feature coming soon!'),
        backgroundColor: Color(0xFF4A90E2),
      ),
    );
  }

  Future<void> _openMealScan(BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    
    // Show options for camera or gallery
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: FitnessAppTheme.white,
      builder: (BuildContext bottomSheetContext) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt, color: FitnessAppTheme.nearlyDarkBlue),
                title: Text('Take Photo', style: TextStyle(color: FitnessAppTheme.nearlyDarkBlue, fontFamily: FitnessAppTheme.fontName)),
                onTap: () {
                  Navigator.pop(bottomSheetContext, 'camera');
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_library, color: FitnessAppTheme.nearlyDarkBlue),
                title: Text('Choose from Gallery', style: TextStyle(color: FitnessAppTheme.nearlyDarkBlue, fontFamily: FitnessAppTheme.fontName)),
                onTap: () {
                  Navigator.pop(bottomSheetContext, 'gallery');
                },
              ),
            ],
          ),
        );
      },
    );

    if (result != null) {
      XFile? image;
      if (result == 'camera') {
        image = await picker.pickImage(source: ImageSource.camera);
      } else if (result == 'gallery') {
        image = await picker.pickImage(source: ImageSource.gallery);
      }

      if (image != null && context.mounted) {
        Navigator.pop(context); // Close the food logging modal
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MealAnalysisScreen(imagePath: image!.path),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FitnessAppTheme.background,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Breakfast',
                  style: TextStyle(
                    fontFamily: FitnessAppTheme.fontName,
                    color: FitnessAppTheme.nearlyDarkBlue,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '0',
                  style: TextStyle(
                    fontFamily: FitnessAppTheme.fontName,
                    color: FitnessAppTheme.grey,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 32),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.0,
                  children: [
                    _buildOptionCard(
                      icon: Icons.search,
                      iconColor: const Color(0xFF4A90E2),
                      label: 'Log Food',
                      onTap: () => _openFoodSearch(context),
                    ),
                    _buildOptionCard(
                      icon: Icons.qr_code_scanner,
                      iconColor: const Color(0xFFE91E63),
                      label: 'Barcode Scan',
                      onTap: () => _openBarcodeScanner(context),
                    ),
                    _buildOptionCard(
                      icon: Icons.mic,
                      iconColor: const Color(0xFF9C27B0),
                      label: 'Voice Log',
                      onTap: () => _openVoiceLog(context),
                    ),
                    _buildOptionCard(
                      icon: Icons.camera_alt,
                      iconColor: const Color(0xFF26A69A),
                      label: 'Meal Scan',
                      onTap: () => _openMealScan(context),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Water, Weight, Exercise sections
                _buildSimpleListItem(
                  icon: '💧',
                  label: 'Water',
                  onTap: () {
                    Navigator.pop(context);
                    // Navigate to water tracking
                  },
                ),
                const SizedBox(height: 12),
                _buildSimpleListItem(
                  icon: '⚖️',
                  label: 'Weight',
                  onTap: () {
                    Navigator.pop(context);
                    // Navigate to weight tracking
                  },
                ),
                const SizedBox(height: 12),
                _buildSimpleListItem(
                  icon: '🔥',
                  label: 'Exercise',
                  onTap: () {
                    Navigator.pop(context);
                    // Navigate to exercise tracking
                  },
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required IconData icon,
    required Color iconColor,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: FitnessAppTheme.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: FitnessAppTheme.grey.withOpacity(0.2),
              offset: const Offset(1.1, 1.1),
              blurRadius: 10.0,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 32),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                fontFamily: FitnessAppTheme.fontName,
                color: FitnessAppTheme.nearlyDarkBlue,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleListItem({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: FitnessAppTheme.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: FitnessAppTheme.grey.withOpacity(0.2),
              offset: const Offset(1.1, 1.1),
              blurRadius: 8.0,
            ),
          ],
        ),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                fontFamily: FitnessAppTheme.fontName,
                color: FitnessAppTheme.nearlyDarkBlue,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Icon(Icons.chevron_right, color: FitnessAppTheme.grey),
          ],
        ),
      ),
    );
  }
}
