import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrilens_flutter/src/features/nutrition/presentation/bloc/nutrition_bloc.dart';
// Assuming your states are in nutrition_state.dart and it's part of nutrition_bloc.dart
// or that nutrition_bloc.dart exports these states.
// If NutritionLoading/NutritionLoaded are directly in nutrition_bloc.dart (and it's not a 'part of' file itself),
// the existing import for nutrition_bloc.dart would suffice.
// However, it's common practice to have states in a separate file.
import 'package:nutrilens_flutter/src/features/nutrition/presentation/bloc/nutrition_state.dart'; // Ensure this path is correct

// If LoadNutritionData is in a separate event file, ensure it's also correctly imported or exported by nutrition_bloc.dart
// import 'package:nutrilens_flutter/src/features/nutrition/presentation/bloc/nutrition_event.dart'; // Only if needed and nutrition_bloc.dart doesn't export it

class MealLogPage extends StatefulWidget {
  const MealLogPage({super.key});

  @override
  State<MealLogPage> createState() => _MealLogPageState();
}

class _MealLogPageState extends State<MealLogPage> {
  final _formKey = GlobalKey<FormState>();
  final _foodNameController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatController = TextEditingController();

  String _selectedMealType = 'Breakfast';

  @override
  void initState() {
    super.initState();
    // Assuming LoadNutritionData is an event class defined in your BLoC structure
    // and accessible via the nutrition_bloc.dart import (or a specific event import if needed).
    context.read<NutritionBloc>().add(const LoadNutritionData());
  }

  @override
  void dispose() {
    _foodNameController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Log'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAddMealForm(),
            const SizedBox(height: 24),
            _buildMealHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildAddMealForm() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add New Meal',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedMealType,
                decoration: const InputDecoration(
                  labelText: 'Meal Type',
                  border: OutlineInputBorder(),
                ),
                items: ['Breakfast', 'Lunch', 'Dinner', 'Snack']
                    .map((meal) => DropdownMenuItem(
                  value: meal,
                  child: Text(meal),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedMealType = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _foodNameController,
                decoration: const InputDecoration(
                  labelText: 'Food Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter food name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _caloriesController,
                      decoration: const InputDecoration(
                        labelText: 'Calories',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Required';
                        }
                        // Could add further validation for numbers if needed
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _proteinController,
                      decoration: const InputDecoration(
                        labelText: 'Protein (g)',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _carbsController,
                      decoration: const InputDecoration(
                        labelText: 'Carbs (g)',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _fatController,
                      decoration: const InputDecoration(
                        labelText: 'Fat (g)',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _addMeal,
                  child: const Text('Add Meal'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMealHistory() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Today\'s Meals',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            BlocBuilder<NutritionBloc, NutritionState>(
              builder: (context, state) {
                if (state is NutritionLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is NutritionLoaded) {
                  // If NutritionLoaded state carries the actual meal list, use it here.
                  // For now, it continues to use the mock _buildMealList.
                  // You would typically pass state.meals (or similar) to _buildMealList.
                  // Example: return _buildMealList(state.meals);
                  return _buildMealList();
                } else if (state is NutritionError) { // Good practice to handle error state
                  return Text('Error: ${state.message}');
                }
                return const Text('No meals logged yet or unsupported state.');
              },
            ),
          ],
        ),
      ),
    );
  }

  // Consider passing the actual list of meals from the NutritionLoaded state to this widget
  // Widget _buildMealList(List<YourMealModel> meals) {
  Widget _buildMealList() {
    // Mock meal data - in a real app, this would come from your NutritionLoaded state
    final meals = [
      {'name': 'Oatmeal', 'calories': 150, 'type': 'Breakfast'},
      {'name': 'Chicken Salad', 'calories': 350, 'type': 'Lunch'},
    ];

    if (meals.isEmpty) {
      return const Text('No meals logged yet.');
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];
        // Explicitly cast or ensure correct types
        final String mealName = meal['name'] as String? ?? 'Unnamed Meal';
        final int mealCalories = meal['calories'] as int? ?? 0;
        final String mealType = meal['type'] as String? ?? 'Unknown Type';

        return ListTile(
          leading: const Icon(Icons.restaurant),
          title: Text(mealName),
          subtitle: Text('$mealCalories kcal • $mealType'),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              // Handle meal deletion
              // Example: context.read<NutritionBloc>().add(DeleteMealEvent(mealId: meal['id'] as String));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$mealName deletion not implemented yet.')),
              );
            },
          ),
        );
      },
    );
  }

  void _addMeal() {
    if (_formKey.currentState!.validate()) {
      // In a real app, you would create a Meal object and dispatch an AddMealEvent
      // For example:
      // final newMeal = Meal(
      //   name: _foodNameController.text,
      //   calories: int.tryParse(_caloriesController.text) ?? 0,
      //   protein: double.tryParse(_proteinController.text) ?? 0,
      //   carbs: double.tryParse(_carbsController.text) ?? 0,
      //   fat: double.tryParse(_fatController.text) ?? 0,
      //   mealType: _selectedMealType,
      //   timestamp: DateTime.now(),
      // );
      // context.read<NutritionBloc>().add(AddMealEvent(newMeal));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Meal added successfully! (Mock)')),
      );

      // Clear form
      _formKey.currentState?.reset(); // Resets form and clears controllers if part of the form
      _foodNameController.clear();
      _caloriesController.clear();
      _proteinController.clear();
      _carbsController.clear();
      _fatController.clear();
      // Optionally reset dropdown to default
      // setState(() {
      //   _selectedMealType = 'Breakfast';
      // });

      // Refresh nutrition data - this might fetch all data again
      // Or your AddMealEvent might update the state directly and trigger a rebuild
      context.read<NutritionBloc>().add(const LoadNutritionData());
    }
  }
}

// You'll need a LoadNutritionData event defined in your nutrition_event.dart (or equivalent)
// For example:
// part of 'nutrition_bloc.dart'; (if using parts)
//
// abstract class NutritionEvent extends Equatable {
//   const NutritionEvent();
//   @override
//   List<Object> get props => [];
// }
//
// class LoadNutritionData extends NutritionEvent {
//   const LoadNutritionData();
// }
//
// class AddMealEvent extends NutritionEvent {
//   final Meal meal; // Assuming you have a Meal model
//   const AddMealEvent(this.meal);
//   @override
//   List<Object> get props => [meal];
// }
