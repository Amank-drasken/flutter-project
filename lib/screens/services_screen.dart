import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../widgets/service_card.dart';
import '../widgets/service_detail_modal.dart';

/// Services Screen - Displays available services
/// Shows cloud solutions, DevOps, monitoring, and other services
class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  // Services data with detailed information and pricing
  final List<Map<String, dynamic>> _services = [
    {
      'name': 'Platform Engineering Services',
      'icon': Icons.architecture,
      'description': 'Standardize environments & reduce release friction',
      'price': 'Custom scope',
      'delivery': 'Custom scope',
      'longDescription':
          'Platform engineering services to standardize environments, reduce release friction, and keep teams shipping safely.',
      'benefits': [
        'Golden paths for teams',
        'Infrastructure as code',
        'Developer portal foundations',
      ],
    },
    {
      'name': 'DevOps & Cloud Services',
      'icon': Icons.cloud,
      'description': 'CI/CD pipelines & cloud infrastructure',
      'price': '₹49,999',
      'delivery': 'Custom timeline',
      'longDescription':
          'DevOps services for startups with cloud infrastructure services, CI/CD pipeline setup, and reliable delivery automation.',
      'benefits': [
        'CI/CD pipeline setup',
        'Cloud infrastructure services',
        'Kubernetes deployment services',
      ],
    },
    {
      'name': 'Managed DevOps Services',
      'icon': Icons.shield,
      'description': '24/7 monitoring & incident response',
      'price': '₹39,999',
      'delivery': 'Per month',
      'longDescription':
          'Managed DevOps with 24/7 monitoring, incident response, cloud operations, and reliability engineering.',
      'benefits': [
        '24/7 monitoring + incident response',
        'Managed cloud and Kubernetes ops',
        'Reliability and cost optimization',
      ],
    },
    {
      'name': 'Observability & Monitoring Services',
      'icon': Icons.monitor_heart,
      'description': 'SLOs, metrics, logs & alerting',
      'price': '₹29,999',
      'delivery': 'Setup cost',
      'longDescription':
          'Observability and monitoring services that improve incident response, uptime, and production visibility.',
      'benefits': [
        'SLOs and alerting',
        'Log, metric, trace dashboards',
        'On-call readiness',
      ],
    },
    {
      'name': 'Custom Software Development Services',
      'icon': Icons.code,
      'description': 'Internal tools & scalable SaaS platforms',
      'price': '₹49,999',
      'delivery': 'Custom timeline',
      'longDescription':
          'Custom software development for internal tools, customer apps, and scalable SaaS platforms.',
      'benefits': [
        'Custom software development',
        'API-first architecture',
        'Scalable infrastructure for SaaS',
      ],
    },
    {
      'name': 'AI / Intelligent Systems',
      'icon': Icons.auto_awesome,
      'description': 'AI automation & workflow optimization',
      'price': 'Custom scope',
      'delivery': 'Custom scope',
      'longDescription':
          'AI-powered systems and workflow automation that reduce manual work and speed up decisions.',
      'benefits': [
        'Business process automation',
        'AI copilots and assistants',
        'Intelligent workflow integrations',
      ],
    },
  ];

  void _showServiceDetails(int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ServiceDetailModal(
        name: _services[index]['name'],
        icon: _services[index]['icon'],
        description: _services[index]['longDescription'],
        details: _services[index],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 600;

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Our Services',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Professional cloud and DevOps solutions',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),

              // Services Grid with improved styling
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isSmallScreen ? 1 : 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemCount: _services.length,
                itemBuilder: (context, index) {
                  final service = _services[index];
                  return ServiceCard(
                    name: service['name'],
                    icon: service['icon'],
                    description: service['description'],
                    price: service['price'],
                    delivery: service['delivery'],
                    onTap: () => _showServiceDetails(index),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
