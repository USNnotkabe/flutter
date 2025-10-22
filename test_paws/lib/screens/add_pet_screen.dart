    import 'package:flutter/material.dart';
    import '../data/models/pet_model.dart';
    import '../data/models/services/api_service.dart';

    class AddPetScreen extends StatefulWidget {
      final Pet? pet;

      AddPetScreen({this.pet});

      @override
      _AddPetScreenState createState() => _AddPetScreenState();
    }

    class _AddPetScreenState extends State<AddPetScreen> {
      final _formKey = GlobalKey<FormState>();
      final ApiService _apiService = ApiService();

      late TextEditingController _nameController;
      late TextEditingController _breedController;
      late TextEditingController _ageController;
      late TextEditingController _colorController;
      late TextEditingController _descriptionController;
      late TextEditingController _priceController;
      late TextEditingController _allergiesController;
      late TextEditingController _medicationsController;
      late TextEditingController _foodPreferencesController;

      String _category = 'dog';
      String _gender = 'male';
      String _listingType = 'adopt';
      String _status = 'available';

      bool _isLoading = false;

      @override
      void initState() {
        super.initState();

        _nameController = TextEditingController(text: widget.pet?.petName ?? '');
        _breedController = TextEditingController(text: widget.pet?.breed ?? '');
        _ageController = TextEditingController(
          text: widget.pet?.age.toString() ?? '',
        );
        _colorController = TextEditingController(text: widget.pet?.color ?? '');
        _descriptionController = TextEditingController(
          text: widget.pet?.description ?? '',
        );
        _priceController = TextEditingController(
          text: widget.pet?.price.toString() ?? '0',
        );
        _allergiesController = TextEditingController(
          text: widget.pet?.allergies ?? '',
        );
        _medicationsController = TextEditingController(
          text: widget.pet?.medications ?? '',
        );
        _foodPreferencesController = TextEditingController(
          text: widget.pet?.foodPreferences ?? '',
        );

        if (widget.pet != null) {
          _category = widget.pet!.category;
          _gender = widget.pet!.gender;
          _listingType = widget.pet!.listingType;
          _status = widget.pet!.status;
        }
      }

      @override
      void dispose() {
        _nameController.dispose();
        _breedController.dispose();
        _ageController.dispose();
        _colorController.dispose();
        _descriptionController.dispose();
        _priceController.dispose();
        _allergiesController.dispose();
        _medicationsController.dispose();
        _foodPreferencesController.dispose();
        super.dispose();
      }

      Future<void> _savePet() async {
        if (!_formKey.currentState!.validate()) return;

        setState(() {
          _isLoading = true;
        });

        try {
          final petData = {
            'pet_name': _nameController.text,
            'category': _category,
            'age': int.tryParse(_ageController.text) ?? 0,
            'breed': _breedController.text,
            'gender': _gender,
            'color': _colorController.text,
            'description': _descriptionController.text,
            'price': double.tryParse(_priceController.text) ?? 0.0,
            'listing_type': _listingType,
            'status': _status,
            'allergies': _allergiesController.text,
            'medications': _medicationsController.text,
            'food_preferences': _foodPreferencesController.text,
          };

          if (widget.pet == null) {
            await _apiService.createPet(petData);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Pet added successfully!')));
          } else {
            await _apiService.updatePet(widget.pet!.id, petData);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Pet updated successfully!')));
          }

          Navigator.pop(context, true);
        } catch (e) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: $e')));
        } finally {
          setState(() {
            _isLoading = false;
          });
        }
      }

      @override
      Widget build(BuildContext context) {
        return Scaffold(
          appBar: AppBar(title: Text(widget.pet == null ? 'Add Pet' : 'Edit Pet')),
          body: _isLoading
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: 'Pet Name *',
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter pet name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),

                        DropdownButtonFormField<String>(
                          value: _category,
                          decoration: InputDecoration(
                            labelText: 'Category *',
                            border: OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(value: 'dog', child: Text('Dog')),
                            DropdownMenuItem(value: 'cat', child: Text('Cat')),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _category = value!;
                            });
                          },
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: _breedController,
                          decoration: InputDecoration(
                            labelText: 'Breed',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: _ageController,
                          decoration: InputDecoration(
                            labelText: 'Age',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                        SizedBox(height: 16),

                        DropdownButtonFormField<String>(
                          value: _gender,
                          decoration: InputDecoration(
                            labelText: 'Gender',
                            border: OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(value: 'male', child: Text('Male')),
                            DropdownMenuItem(
                              value: 'female',
                              child: Text('Female'),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _gender = value!;
                            });
                          },
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: _colorController,
                          decoration: InputDecoration(
                            labelText: 'Color',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: _descriptionController,
                          decoration: InputDecoration(
                            labelText: 'Description',
                            border: OutlineInputBorder(),
                          ),
                          maxLines: 3,
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: _priceController,
                          decoration: InputDecoration(
                            labelText: 'Price *',
                            border: OutlineInputBorder(),
                            prefixText: '₱ ',
                          ),
                          keyboardType: TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter price';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),

                        DropdownButtonFormField<String>(
                          value: _listingType,
                          decoration: InputDecoration(
                            labelText: 'Listing Type *',
                            border: OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'adopt',
                              child: Text('For Adoption'),
                            ),
                            DropdownMenuItem(
                              value: 'sell',
                              child: Text('For Sale'),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _listingType = value!;
                            });
                          },
                        ),
                        SizedBox(height: 16),

                        DropdownButtonFormField<String>(
                          value: _status,
                          decoration: InputDecoration(
                            labelText: 'Status *',
                            border: OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'available',
                              child: Text('Available'),
                            ),
                            DropdownMenuItem(
                              value: 'adopted',
                              child: Text('Adopted'),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _status = value!;
                            });
                          },
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: _allergiesController,
                          decoration: InputDecoration(
                            labelText: 'Allergies',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: _medicationsController,
                          decoration: InputDecoration(
                            labelText: 'Medications',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: _foodPreferencesController,
                          decoration: InputDecoration(
                            labelText: 'Food Preferences',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 24),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _savePet,
                            style: ElevatedButton.styleFrom(  
                              padding: EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: Text(
                              widget.pet == null ? 'Add Pet' : 'Update Pet',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),  
                        ),
                      ],
                    ),
                  ),
                ),
        );
      }
    }
