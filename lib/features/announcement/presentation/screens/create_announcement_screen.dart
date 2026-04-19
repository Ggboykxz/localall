import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/validators.dart';
import '../../../../domain/entities/announcement.dart';
import '../bloc/announcement_bloc.dart';

class CreateAnnouncementScreen extends StatefulWidget {
  const CreateAnnouncementScreen({super.key});

  @override
  State<CreateAnnouncementScreen> createState() => _CreateAnnouncementScreenState();
}

class _CreateAnnouncementScreenState extends State<CreateAnnouncementScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _cautionController = TextEditingController();
  final _addressController = TextEditingController();

  String _selectedCategory = AppConstants.categories.first;
  String? _selectedSubCategory;
  String _selectedCity = AppConstants.gabonCities.first;
  PriceType _priceType = PriceType.daily;
  final List<String> _images = [];
  final List<String> _amenities = [];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _cautionController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Publier une annonce'),
      ),
      body: BlocConsumer<AnnouncementBloc, AnnouncementState>(
        listener: (context, state) {
          if (state is AnnouncementCreated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Annonce créée avec succès!'),
                backgroundColor: AppColors.success,
              ),
            );
            Navigator.pop(context);
          } else if (state is AnnouncementError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Photos', style: AppTextStyles.h4),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 120,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 100,
                            height: 100,
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.divider),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_a_photo, color: AppColors.textSecondary),
                                SizedBox(height: 4),
                                Text('Ajouter', style: TextStyle(fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                        ..._images.map((url) => Container(
                              width: 100,
                              height: 100,
                              margin: const EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
                              ),
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(labelText: 'Titre de l\'annonce'),
                    validator: (v) => Validators.validateRequired(v, 'Le titre'),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    decoration: const InputDecoration(labelText: 'Catégorie'),
                    items: AppConstants.categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
                    onChanged: (value) => setState(() {
                      _selectedCategory = value!;
                      _selectedSubCategory = null;
                    }),
                  ),
                  if (AppConstants.subCategories.containsKey(_selectedCategory)) ...[
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _selectedSubCategory,
                      decoration: const InputDecoration(labelText: 'Sous-catégorie'),
                      items: AppConstants.subCategories[_selectedCategory]!
                          .map((sub) => DropdownMenuItem(value: sub, child: Text(sub)))
                          .toList(),
                      onChanged: (value) => setState(() => _selectedSubCategory = value),
                    ),
                  ],
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 5,
                    decoration: const InputDecoration(labelText: 'Description', alignLabelWithHint: true),
                    validator: (v) => Validators.validateRequired(v, 'La description'),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'Prix (FCA)', prefixText: ''),
                          validator: Validators.validatePrice,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<PriceType>(
                          value: _priceType,
                          decoration: const InputDecoration(labelText: 'Type de prix'),
                          items: const [
                            DropdownMenuItem(value: PriceType.daily, child: Text('Jour')),
                            DropdownMenuItem(value: PriceType.weekly, child: Text('Semaine')),
                            DropdownMenuItem(value: PriceType.monthly, child: Text('Mois')),
                          ],
                          onChanged: (v) => setState(() => _priceType = v!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _cautionController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Caution (FCA)', hintText: 'Optionnel'),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedCity,
                    decoration: const InputDecoration(labelText: 'Ville'),
                    items: AppConstants.gabonCities.map((city) => DropdownMenuItem(value: city, child: Text(city))).toList(),
                    onChanged: (value) => setState(() => _selectedCity = value!),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(labelText: 'Adresse (optionnel)'),
                  ),
                  const SizedBox(height: 24),
                  Text('Équipements', style: AppTextStyles.h4),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      'WiFi',
                      'Climatisation',
                      'Parking',
                      'Cuisine',
                      'Machine à laver',
                      'Télévision',
                      'Balcon',
                      'Animaux acceptés',
                    ].map((amenity) {
                      final isSelected = _amenities.contains(amenity);
                      return FilterChip(
                        label: Text(amenity),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _amenities.add(amenity);
                            } else {
                              _amenities.remove(amenity);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: state is AnnouncementLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                final announcement = Announcement(
                                  id: '',
                                  title: _titleController.text,
                                  description: _descriptionController.text,
                                  category: _selectedCategory,
                                  subCategory: _selectedSubCategory,
                                  images: _images,
                                  price: double.parse(_priceController.text),
                                  priceType: _priceType,
                                  caution: _cautionController.text.isNotEmpty ? double.parse(_cautionController.text) : null,
                                  ownerId: '',
                                  ownerName: '',
                                  city: _selectedCity,
                                  address: _addressController.text.isNotEmpty ? _addressController.text : null,
                                  amenities: _amenities,
                                  createdAt: DateTime.now(),
                                );
                                context.read<AnnouncementBloc>().add(CreateAnnouncement(announcement: announcement));
                              }
                            },
                      child: state is AnnouncementLoading
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Text('Publier l\'annonce'),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}