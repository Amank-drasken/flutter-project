import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../providers/project_provider.dart';
import '../widgets/project_tile.dart';

/// Projects Screen - Displays projects from API
/// Fetches data from Fake Store API with pull-to-refresh
class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch projects on screen load
    Future.delayed(Duration.zero, () {
      if (mounted) {
        context.read<ProjectProvider>().fetchProjects();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: SafeArea(
        child: Consumer<ProjectProvider>(
          builder: (context, provider, _) {
            return RefreshIndicator(
              onRefresh: () async {
                await context.read<ProjectProvider>().fetchProjects();
              },
              backgroundColor: AppColors.bgDarkSecondary,
              color: AppColors.primary,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Text(
                        'Projects',
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Public projects from API',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Loading State
                      if (provider.isLoading)
                        Column(
                          children: [
                            const SizedBox(height: 100),
                            Center(
                              child: Column(
                                children: [
                                  CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.primary,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Loading projects...',
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                      // Error State
                      if (!provider.isLoading && provider.errorMessage != null)
                        Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.error_outline,
                                size: 48,
                                color: AppColors.error,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                provider.errorMessage!,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: AppColors.error,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () {
                                  context
                                      .read<ProjectProvider>()
                                      .fetchProjects();
                                },
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),

                      // Success State - Projects List
                      if (!provider.isLoading && provider.errorMessage == null)
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: provider.projects.length,
                          itemBuilder: (context, index) {
                            final project = provider.projects[index];
                            // Generate category based on ID for variety
                            final categories = [
                              'Backend',
                              'Frontend',
                              'DevOps',
                              'Infrastructure',
                              'Database',
                              'Security',
                            ];
                            final categoryIndex =
                                (project.id - 1) % categories.length;
                            final category =
                                categories[categoryIndex.clamp(
                                  0,
                                  categories.length - 1,
                                )];
                            return ProjectTile(
                              id: project.id,
                              title: project.title,
                              completed: project.completed,
                              category: category,
                              progress: project.progress,
                              onTap: () {
                                // Show project details in snackbar
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      project.completed
                                          ? '✅ Project ${project.id} completed!'
                                          : '⏳ Project ${project.id} pending',
                                    ),
                                    backgroundColor: project.completed
                                        ? AppColors.success
                                        : AppColors.warning,
                                    duration: const Duration(seconds: 2),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                            );
                          },
                        ),

                      // Empty State
                      if (!provider.isLoading &&
                          provider.errorMessage == null &&
                          provider.projects.isEmpty)
                        Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.folder_outlined,
                                size: 48,
                                color: AppColors.textTertiary,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No projects found',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: AppColors.textTertiary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
