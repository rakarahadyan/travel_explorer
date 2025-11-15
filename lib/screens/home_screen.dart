import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../widgets/destination_card.dart';
import '../widgets/category_chip.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'All';
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = searchQuery;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Destination> getFilteredDestinations() {
    List<Destination> filtered = dummyDestinations;

    if (selectedCategory != 'All') {
      filtered = filtered
          .where((dest) => dest.category == selectedCategory)
          .toList();
    }

    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (dest) =>
                dest.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                dest.location.toLowerCase().contains(searchQuery.toLowerCase()),
          )
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final filteredDestinations = getFilteredDestinations();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue.shade50, Colors.purple.shade50],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                expandedHeight: 60,
                floating: true,
                // pinned: true,
                centerTitle: true,
                automaticallyImplyLeading: false,
                backgroundColor: Colors.transparent,
                elevation: 0,
                title: const Text(
                  'Explore',
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                  ),
                ),
              ),

              // Search Bar
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Search destinations...',
                        prefixIcon: const Icon(Icons.search),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  // Clear both the controller and the state so UI updates correctly
                                  _searchController.clear();
                                  setState(() {
                                    searchQuery = '';
                                  });
                                  // Remove focus from the input after clearing
                                  FocusScope.of(context).unfocus();
                                },
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
              ),

              // Categories
              SliverToBoxAdapter(
                child: Container(
                  height: 60,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      CategoryChip(
                        label: 'All',
                        icon: Icons.grid_view,
                        isSelected: selectedCategory == 'All',
                        onTap: () {
                          setState(() {
                            selectedCategory = 'All';
                          });
                        },
                      ),
                      const SizedBox(width: 12),
                      CategoryChip(
                        label: 'Beach',
                        icon: Icons.beach_access,
                        isSelected: selectedCategory == 'Beach',
                        onTap: () {
                          setState(() {
                            selectedCategory = 'Beach';
                          });
                        },
                      ),
                      const SizedBox(width: 12),
                      CategoryChip(
                        label: 'Mountain',
                        icon: Icons.terrain,
                        isSelected: selectedCategory == 'Mountain',
                        onTap: () {
                          setState(() {
                            selectedCategory = 'Mountain';
                          });
                        },
                      ),
                      const SizedBox(width: 12),
                      CategoryChip(
                        label: 'Cultural',
                        icon: Icons.temple_buddhist,
                        isSelected: selectedCategory == 'Cultural',
                        onTap: () {
                          setState(() {
                            selectedCategory = 'Cultural';
                          });
                        },
                      ),
                      const SizedBox(width: 12),
                      CategoryChip(
                        label: 'Wildlife',
                        icon: Icons.pets,
                        isSelected: selectedCategory == 'Wildlife',
                        onTap: () {
                          setState(() {
                            selectedCategory = 'Wildlife';
                          });
                        },
                      ),
                      const SizedBox(width: 12),
                      CategoryChip(
                        label: 'Nature',
                        icon: Icons.nature,
                        isSelected: selectedCategory == 'Nature',
                        onTap: () {
                          setState(() {
                            selectedCategory = 'Nature';
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // Results Count
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Text(
                    '${filteredDestinations.length} destinations found',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              // Destinations Grid
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: filteredDestinations.isEmpty
                    ? SliverToBoxAdapter(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 50),
                              Icon(
                                Icons.search_off,
                                size: 80,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No destinations found',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : SliverGrid(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.75,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                            ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          return DestinationCard(
                            destination: filteredDestinations[index],
                          );
                        }, childCount: filteredDestinations.length),
                      ),
              ),

              // Bottom Padding
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
