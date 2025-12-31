// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:foodie_quest/models/recipe.dart';
import 'package:foodie_quest/providers/recipe_provider.dart';
import 'package:foodie_quest/providers/photo_provider.dart';
import 'package:foodie_quest/screens/home_screen.dart';
import 'package:foodie_quest/services/supabase_service.dart';

void main() {
  setUpAll(() async {
    // Initialize Supabase for testing
    await SupabaseService.initialize();
  });

  testWidgets('FoodieQuest app displays Recipes tab', (WidgetTester tester) async {
    // Create mock providers
    final recipeProvider = RecipeProvider();
    final photoProvider = PhotoProvider();

    // Build our app with mock providers
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<RecipeProvider>.value(value: recipeProvider),
          ChangeNotifierProvider<PhotoProvider>.value(value: photoProvider),
        ],
        child: MaterialApp(
          title: 'FoodieQuest',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        ),
      ),
    );

    // Wait for async operations
    await tester.pumpAndSettle();

    // Verify the app displays
    expect(find.text('FoodieQuest'), findsWidgets);
    expect(find.text('Recipes'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);

    // Verify initial state shows "No recipes found"
    expect(find.text('No recipes found.'), findsOneWidget);
  });

  testWidgets('Recipe list displays recipes correctly', (WidgetTester tester) async {
    // Create providers with test data
    final recipeProvider = RecipeProvider();
    final photoProvider = PhotoProvider();

    // Add test recipe data using the testing method
    recipeProvider.setRecipesForTesting([
      Recipe(
        id: 1,
        title: 'Test Recipe',
        description: 'A delicious test recipe',
        ingredients: 'Ingredient 1, Ingredient 2',
        instructions: 'Mix and cook',
        imageUrl: 'https://example.com/image.jpg',
        rating: 4.5,
      ),
    ]);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<RecipeProvider>.value(value: recipeProvider),
          ChangeNotifierProvider<PhotoProvider>.value(value: photoProvider),
        ],
        child: MaterialApp(
          title: 'FoodieQuest',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify recipe is displayed
    expect(find.text('Test Recipe'), findsOneWidget);
    expect(find.text('A delicious test recipe'), findsOneWidget);
  });

  testWidgets('Favorite toggle works correctly', (WidgetTester tester) async {
    // Create providers with test data
    final recipeProvider = RecipeProvider();
    final photoProvider = PhotoProvider();

    recipeProvider.setRecipesForTesting([
      Recipe(
        id: 1,
        title: 'Favorite Test Recipe',
        description: 'Test description',
        ingredients: 'Test ingredients',
        instructions: 'Test instructions',
        imageUrl: '',
        rating: 5.0,
      ),
    ]);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<RecipeProvider>.value(value: recipeProvider),
          ChangeNotifierProvider<PhotoProvider>.value(value: photoProvider),
        ],
        child: MaterialApp(
          title: 'FoodieQuest',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Find and tap the favorite button
    expect(find.byIcon(Icons.favorite_border), findsWidgets);

    // Tap the favorite icon button
    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pumpAndSettle();

    // Verify favorite is now marked
    expect(find.byIcon(Icons.favorite), findsWidgets);
  });
}
