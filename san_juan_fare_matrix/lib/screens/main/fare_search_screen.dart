import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../providers/fare_provider.dart';
import '../../providers/auth_provider.dart';
import '../../config/theme.dart';

class FareSearchScreen extends StatefulWidget {
  const FareSearchScreen({super.key});

  @override
  State<FareSearchScreen> createState() => _FareSearchScreenState();
}

class _FareSearchScreenState extends State<FareSearchScreen> {
  final String _selectedOrigin = 'San Juan'; // Fixed to San Juan
  String? _selectedDestination;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FareProvider>(context, listen: false).loadFares();
    });
  }

  Future<void> _searchFare() async {
    if (_selectedDestination == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a destination'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final fareProvider = Provider.of<FareProvider>(context, listen: false);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    try {
      Map<String, dynamic>? fareData;

      if (authProvider.isAuthenticated) {
        // Get discounted fare for authenticated user
        fareData = await fareProvider.getDiscountedFare(
          origin: _selectedOrigin,
          destination: _selectedDestination!,
        );
      } else {
        // Get regular fare for non-authenticated user
        final fare = await fareProvider.searchFares(
          origin: _selectedOrigin,
          destination: _selectedDestination!,
        );

        if (fare != null) {
          fareData = {
            'route': {'origin': fare.origin, 'destination': fare.destination},
            'regular_fare': fare.regularFare,
            'discounted_fare': fare.regularFare,
            'passenger_type': 'regular',
            'discount_percentage': 0,
          };
        }
      }

      if (fareData != null && mounted) {
        context.go(
          '/fare-result',
          extra: {
            'origin': _selectedOrigin,
            'destination': _selectedDestination,
            'fareData': fareData,
          },
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(fareProvider.error ?? 'Route not found'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(title: const Text('Search Fares')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Search Form Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Plan Your Journey',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Select your origin and destination to find the best fare',
                      style: TextStyle(color: AppTheme.textSecondaryColor),
                    ),
                    const SizedBox(height: 24),

                    // Origin Field (Fixed to San Juan)
                    TextFormField(
                      initialValue: _selectedOrigin,
                      decoration: const InputDecoration(
                        labelText: 'From (Origin)',
                        prefixIcon: Icon(Icons.my_location),
                        suffixIcon: Icon(
                          Icons.lock,
                          color: AppTheme.textSecondaryColor,
                        ),
                      ),
                      enabled: false,
                      style: const TextStyle(
                        color: AppTheme.textSecondaryColor,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Destination Dropdown (Dynamic from database)
                    Consumer<FareProvider>(
                      builder: (context, fareProvider, child) {
                        final availableDestinations = fareProvider.fares
                            .where((fare) => fare.origin == _selectedOrigin)
                            .map((fare) => fare.destination)
                            .toSet()
                            .toList();

                        if (fareProvider.isLoading) {
                          return DropdownButtonFormField<String>(
                            decoration: const InputDecoration(
                              labelText: 'To (Destination)',
                              prefixIcon: Icon(Icons.location_on),
                              suffixIcon: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                            items: const [],
                            onChanged: null,
                          );
                        }

                        if (availableDestinations.isEmpty) {
                          return DropdownButtonFormField<String>(
                            decoration: const InputDecoration(
                              labelText: 'To (Destination)',
                              prefixIcon: Icon(Icons.location_on),
                              helperText:
                                  'No destinations available. Please add routes in admin panel.',
                            ),
                            items: const [],
                            onChanged: null,
                          );
                        }

                        return DropdownButtonFormField<String>(
                          initialValue:
                              availableDestinations.contains(
                                _selectedDestination,
                              )
                              ? _selectedDestination
                              : null,
                          decoration: const InputDecoration(
                            labelText: 'To (Destination)',
                            prefixIcon: Icon(Icons.location_on),
                          ),
                          items: availableDestinations.map((destination) {
                            return DropdownMenuItem<String>(
                              value: destination,
                              child: Text(destination),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedDestination = value;
                            });
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 24),

                    // Search Button
                    ElevatedButton(
                      onPressed: _isLoading ? null : _searchFare,
                      child: _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.search),
                                SizedBox(width: 8),
                                Text('Search Fares'),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // User Info Card (if authenticated)
            Consumer<AuthProvider>(
              builder: (context, authProvider, child) {
                if (!authProvider.isAuthenticated) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 48,
                            color: AppTheme.primaryColor.withValues(alpha: 0.7),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Sign in for Personalized Fares',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Log in to get discounted fares based on your passenger type and save your search history.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppTheme.textSecondaryColor,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => context.go('/auth/login'),
                            child: const Text('Sign In'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final user = authProvider.user!;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.person,
                            color: AppTheme.primaryColor,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Searching as ${user.passengerTypeDisplay}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (user.discountPercentage > 0)
                                Text(
                                  'You get ${(user.discountPercentage * 100).toInt()}% discount on fares',
                                  style: const TextStyle(
                                    color: AppTheme.successColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                )
                              else
                                const Text(
                                  'Regular fare pricing applies',
                                  style: TextStyle(
                                    color: AppTheme.textSecondaryColor,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            // Popular Routes
            Text(
              'Popular Routes',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Consumer<FareProvider>(
              builder: (context, fareProvider, child) {
                final availableDestinations = fareProvider.fares
                    .where((fare) => fare.origin == _selectedOrigin)
                    .map((fare) => fare.destination)
                    .take(3) // Show only first 3 as popular routes
                    .toList();

                if (availableDestinations.isEmpty) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 48,
                            color: AppTheme.primaryColor.withValues(alpha: 0.7),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'No Routes Available',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Please add fare routes in the admin panel to see available destinations.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppTheme.textSecondaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Column(
                  children: availableDestinations.map((destination) {
                    return _PopularRouteCard(
                      origin: _selectedOrigin,
                      destination: destination,
                      onTap: () {
                        setState(() {
                          _selectedDestination = destination;
                        });
                      },
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PopularRouteCard extends StatelessWidget {
  final String origin;
  final String destination;
  final VoidCallback onTap;

  const _PopularRouteCard({
    required this.origin,
    required this.destination,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: AppTheme.primaryColor,
          child: Icon(Icons.route, color: Colors.white),
        ),
        title: Text('$origin → $destination'),
        subtitle: const Text('Tap to select this route'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
