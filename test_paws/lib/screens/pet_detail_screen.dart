import 'package:flutter/material.dart';
import '../data/models/pet_model.dart';
import 'add_pet_screen.dart';

class PetDetailScreen extends StatelessWidget {
  final Pet pet;
  final VoidCallback onUpdate;
  final VoidCallback onDelete;

  PetDetailScreen({
    required this.pet,
    required this.onUpdate,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pet.petName),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddPetScreen(pet: pet)),
              );
              if (result == true) {
                onUpdate();
                Navigator.pop(context);
              }
            },
          ),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () {
              onDelete();
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with category badge
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24),
              color: pet.category == 'cat'
                  ? Colors.orange[100]
                  : Colors.blue[100],
              child: Column(
                children: [
                  Icon(
                    Icons.pets,
                    size: 80,
                    color: pet.category == 'cat' ? Colors.orange : Colors.blue,
                  ),
                  SizedBox(height: 16),
                  Text(
                    pet.petName,
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Chip(
                    label: Text(pet.category.toUpperCase()),
                    backgroundColor: pet.category == 'cat'
                        ? Colors.orange
                        : Colors.blue,
                    labelStyle: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            // Basic Info Section
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Basic Information',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  _buildInfoCard(Icons.pets, 'Breed', pet.breed),
                  _buildInfoCard(Icons.cake, 'Age', '${pet.age} years old'),
                  _buildInfoCard(
                    pet.gender == 'male' ? Icons.male : Icons.female,
                    'Gender',
                    pet.gender.toUpperCase(),
                  ),
                  _buildInfoCard(Icons.palette, 'Color', pet.color),

                  SizedBox(height: 24),

                  // Price Section
                  Text(
                    'Price & Availability',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: pet.listingType == 'adopt'
                          ? Colors.green[50]
                          : Colors.purple[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: pet.listingType == 'adopt'
                            ? Colors.green
                            : Colors.purple,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          pet.listingType == 'adopt'
                              ? 'FOR ADOPTION'
                              : 'FOR SALE',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: pet.listingType == 'adopt'
                                ? Colors.green[800]
                                : Colors.purple[800],
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          pet.listingType == 'adopt'
                              ? 'Free'
                              : '₱${pet.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: pet.status == 'available'
                                ? Colors.green
                                : Colors.grey,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            pet.status.toUpperCase(),
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 24),

                  // Description
                  if (pet.description.isNotEmpty) ...[
                    Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(pet.description, style: TextStyle(fontSize: 16)),
                    SizedBox(height: 24),
                  ],

                  // Health Info
                  Text(
                    'Health Information',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  if (pet.allergies.isNotEmpty)
                    _buildInfoCard(Icons.warning, 'Allergies', pet.allergies),
                  if (pet.medications.isNotEmpty)
                    _buildInfoCard(
                      Icons.medication,
                      'Medications',
                      pet.medications,
                    ),
                  if (pet.foodPreferences.isNotEmpty)
                    _buildInfoCard(
                      Icons.restaurant,
                      'Food Preferences',
                      pet.foodPreferences,
                    ),

                  if (pet.allergies.isEmpty &&
                      pet.medications.isEmpty &&
                      pet.foodPreferences.isEmpty)
                    Text(
                      'No health information available',
                      style: TextStyle(
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        subtitle: Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
