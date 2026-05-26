import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Slate 900
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B), // Slate 800
        elevation: 0,
        title: const Text(
          'SWD Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Color(0xFF38BDF8)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Header
              Text(
                'Welcome, Developer',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your Feature-First Clean Architecture is successfully configured and ready.',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 30),

              // Architectural Section Title
              const Text(
                'ARCHITECTURE LAYERS',
                style: TextStyle(
                  color: Color(0xFF38BDF8), // Sky 400
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 16),

              // Architecture Grid/List
              _buildArchitectureCard(
                context,
                title: 'Presentation Layer',
                subtitle: 'Screens, Widgets, Blocs/Cubits',
                description:
                    'Handles UI layout, rendering, and reactive state management. Only interacts with the Domain layer by invoking Use Cases.',
                color: const Color(0xFF38BDF8), // Sky Blue
                icon: Icons.palette_outlined,
              ),
              const SizedBox(height: 16),
              _buildArchitectureCard(
                context,
                title: 'Domain Layer (Independent)',
                subtitle: 'Entities, Use Cases, Repository Contracts',
                description:
                    'The business heart of the application. Contains business models (entities) and rules (use cases). Depends on nothing else.',
                color: const Color(0xFFF43F5E), // Rose Red
                icon: Icons.extension_outlined,
              ),
              const SizedBox(height: 16),
              _buildArchitectureCard(
                context,
                title: 'Data Layer',
                subtitle: 'Models, Data Sources, Repositories',
                description:
                    'Retrieves and maps data from remote APIs (Dio) or local databases. Implements repositories defined in the Domain layer.',
                color: const Color(0xFF10B981), // Emerald Green
                icon: Icons.storage_outlined,
              ),
              const SizedBox(height: 16),
              _buildArchitectureCard(
                context,
                title: 'Shared Core',
                subtitle: 'DI, Routing, Themes, Constants',
                description:
                    'Shared utilities, themes, routing configuration (GoRouter), and dependency injection definitions (GetIt).',
                color: const Color(0xFFF59E0B), // Amber Yellow
                icon: Icons.settings_input_component_outlined,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArchitectureCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String description,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B), // Slate 800
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: color.withValues(alpha: 0.8),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 14,
                      height: 1.4,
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
}
