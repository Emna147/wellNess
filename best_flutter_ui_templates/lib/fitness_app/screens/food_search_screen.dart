import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../fitness_app_theme.dart';
import '../services/food_service.dart';
import '../models/food_item.dart';

class FoodSearchScreen extends StatefulWidget {
  final String mealType;
  
  const FoodSearchScreen({Key? key, required this.mealType}) : super(key: key);

  @override
  _FoodSearchScreenState createState() => _FoodSearchScreenState();
}

class _FoodSearchScreenState extends State<FoodSearchScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late TabController _tabController;
  List<FoodItem> _searchResults = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    final foodService = Provider.of<FoodService>(context, listen: false);
    _searchResults = foodService.foodDatabase;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    final foodService = Provider.of<FoodService>(context, listen: false);
    setState(() {
      _isSearching = query.isNotEmpty;
      _searchResults = foodService.searchFood(query);
    });
  }

  void _showAddFoodDialog(FoodItem food) {
    double servingAmount = 1.0;
    final servingController = TextEditingController(text: '1.0');

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: FitnessAppTheme.white,
          title: Text(
            food.name,
            style: TextStyle(
              fontFamily: FitnessAppTheme.fontName,
              color: FitnessAppTheme.nearlyDarkBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${food.calories} cal per ${food.servingSize} ${food.servingUnit}',
                style: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  color: FitnessAppTheme.grey,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: servingController,
                keyboardType: TextInputType.number,
                style: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  color: FitnessAppTheme.nearlyDarkBlue,
                ),
                decoration: InputDecoration(
                  labelText: 'Serving Amount',
                  labelStyle: TextStyle(
                    fontFamily: FitnessAppTheme.fontName,
                    color: FitnessAppTheme.grey,
                  ),
                  suffixText: food.servingUnit,
                  suffixStyle: TextStyle(
                    fontFamily: FitnessAppTheme.fontName,
                    color: FitnessAppTheme.grey,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: FitnessAppTheme.grey.withOpacity(0.5)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: FitnessAppTheme.nearlyBlue),
                  ),
                ),
                onChanged: (value) {
                  servingAmount = double.tryParse(value) ?? 1.0;
                },
              ),
              const SizedBox(height: 16),
              Text(
                'Total: ${((food.calories / food.servingSize) * servingAmount).round()} calories',
                style: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  color: FitnessAppTheme.nearlyDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  color: FitnessAppTheme.grey,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final foodService = Provider.of<FoodService>(context, listen: false);
                foodService.addMeal(food, servingAmount, widget.mealType);
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Close search screen
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: FitnessAppTheme.nearlyBlue,
              ),
              child: Text(
                'Add',
                style: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FitnessAppTheme.background,
      appBar: AppBar(
        backgroundColor: FitnessAppTheme.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: FitnessAppTheme.nearlyDarkBlue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Select a Meal',
          style: TextStyle(
            fontFamily: FitnessAppTheme.fontName,
            fontWeight: FontWeight.w600,
            color: FitnessAppTheme.nearlyDarkBlue,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: FitnessAppTheme.white,
            child: TextField(
              controller: _searchController,
              style: TextStyle(
                fontFamily: FitnessAppTheme.fontName,
                color: FitnessAppTheme.nearlyDarkBlue,
              ),
              decoration: InputDecoration(
                hintText: 'Search for a food',
                hintStyle: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  color: FitnessAppTheme.grey,
                ),
                prefixIcon: Icon(Icons.search, color: FitnessAppTheme.grey),
                filled: true,
                fillColor: FitnessAppTheme.nearlyWhite,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: FitnessAppTheme.nearlyBlue, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: FitnessAppTheme.nearlyBlue, width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: FitnessAppTheme.nearlyBlue, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
              onChanged: _performSearch,
            ),
          ),
          Container(
            color: FitnessAppTheme.white,
            child: TabBar(
              controller: _tabController,
              indicatorColor: FitnessAppTheme.nearlyBlue,
              labelColor: FitnessAppTheme.nearlyDarkBlue,
              unselectedLabelColor: FitnessAppTheme.grey,
              labelStyle: TextStyle(
                fontFamily: FitnessAppTheme.fontName,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: TextStyle(
                fontFamily: FitnessAppTheme.fontName,
                fontWeight: FontWeight.w500,
              ),
              tabs: const [
                Tab(text: 'All'),
                Tab(text: 'My Meals'),
                Tab(text: 'My Recipes'),
                Tab(text: 'My Foods'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _buildFoodList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodList() {
    if (_searchResults.isEmpty) {
      return Center(
        child: Text(
          'No food items found',
          style: TextStyle(
            fontFamily: FitnessAppTheme.fontName,
            color: FitnessAppTheme.grey,
            fontSize: 16,
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _searchResults.length,
      separatorBuilder: (context, index) => const Divider(color: Colors.white12),
      itemBuilder: (context, index) {
        final food = _searchResults[index];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: FitnessAppTheme.nearlyWhite,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text('🍽️', style: TextStyle(fontSize: 24)),
            ),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  food.name,
                  style: TextStyle(
                    fontFamily: FitnessAppTheme.fontName,
                    color: FitnessAppTheme.nearlyDarkBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (food.isVerified)
                const Icon(Icons.verified, color: Color(0xFF87D068), size: 20),
            ],
          ),
          subtitle: Text(
            '${food.calories} cal, ${food.servingSize} ${food.servingUnit}',
            style: TextStyle(
              fontFamily: FitnessAppTheme.fontName,
              color: FitnessAppTheme.grey,
              fontSize: 14,
            ),
          ),
          trailing: IconButton(
            icon: Icon(Icons.add_circle, color: FitnessAppTheme.nearlyBlue, size: 32),
            onPressed: () => _showAddFoodDialog(food),
          ),
        );
      },
    );
  }
}
