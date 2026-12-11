import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'models/experience_model.dart';
import 'models/project_model.dart';

/// ─────────────────────────────────────────────────────────
/// Single source of truth for ALL portfolio content.
/// Edit this file to update your portfolio — no digging
/// through widget trees.
///
/// Content follows the resume in web/resume/Nandu-Viswanathan-Resume.pdf.
/// When you update the resume, replace that file and update this one.
/// ─────────────────────────────────────────────────────────
abstract final class PortfolioData {
  // ── Identity ─────────────────────────────────────────
  static const String name = 'Nandu Viswanathan';
  static const String initials = 'NV';
  static const String role = 'Senior Software Engineer';
  static const String location = 'Kochi, Kerala, India';

  /// Path of the resume PDF, relative to the site root (see web/resume/).
  static const String resumePath = 'resume/Nandu-Viswanathan-Resume.pdf';

  // ── Hero ─────────────────────────────────────────────
  static const String heroHeadline =
      'I build mobile apps and the cloud backends behind them.';
  static const String heroSummary =
      '6+ years building Flutter apps and AWS serverless backends for '
      'healthcare, IoT and industrial clients in the US and UK.';

  // ── About ────────────────────────────────────────────
  static const String aboutTitle = 'From the device to the cloud';
  static const List<String> aboutParagraphs = [
    "I'm a Senior Software Engineer with 6+ years of experience building "
        'cross-platform mobile apps and cloud backends for healthcare, IoT '
        'and industrial clients in the US and UK.',
    'I specialize in Flutter apps that talk to real hardware over BLE, '
        'Wi-Fi and MQTT, including medical wearables, smart thermostats and '
        'pool controllers, and in secure Node.js and AWS serverless backends '
        'with JWT authentication, role-based access control and AES-256 '
        'encryption of patient health information (PHI).',
    'I use AI coding tools such as Claude Code and Cursor to speed up '
        'development, with human review of all generated code.',
  ];

  static const List<({IconData icon, String title, String description})>
  focusAreas = [
    (
      icon: Icons.phone_iphone_rounded,
      title: 'Mobile apps',
      description:
          'Flutter apps for iOS and Android with Riverpod, offline-first '
          'SQLite storage, and push and local notifications.',
    ),
    (
      icon: Icons.sensors_rounded,
      title: 'Connected devices',
      description:
          'BLE, Wi-Fi, MQTT and custom TCP binary protocols for medical '
          'wearables, smart HVAC, pool controllers and hospital systems.',
    ),
    (
      icon: Icons.cloud_outlined,
      title: 'Cloud backends',
      description:
          'Node.js on AWS Lambda, API Gateway, DynamoDB, Cognito and S3, with '
          'OpenAPI-documented REST APIs and multi-tenant architecture.',
    ),
    (
      icon: Icons.lock_outline_rounded,
      title: 'Secure data',
      description:
          'JWT authentication, role-based access control, field-level AES-256 '
          'encryption of patient data, and HTTPS/TLS.',
    ),
  ];

  // ── Experience ───────────────────────────────────────
  static const String experienceTitle = "Where I've worked";
  static const List<ExperienceModel> experience = [
    ExperienceModel(
      role: 'Senior Software Engineer',
      company: 'Gadgeon Smart Systems Pvt. Ltd.',
      location: 'Kochi, India',
      period: 'Sep 2024 – Present',
      bullets: [
        'Build Flutter apps for healthcare and IoT devices with BLE '
            'communication, offline-first SQLite storage and Riverpod state '
            'management.',
        'Develop Node.js backends on AWS serverless (Lambda, API Gateway, '
            'DynamoDB, Cognito, S3, RDS) for multi-tenant and medical '
            'platforms.',
        'Secure patient and customer data with JWT authentication, '
            'role-based access control, field-level AES-256 encryption and '
            'HTTPS/TLS.',
        'Design and document REST APIs with OpenAPI (Swagger) and integrate '
            'hospital systems and IoT gateways over a custom TCP binary '
            'protocol.',
        'Use Claude Code, Cursor and GitHub Copilot to speed up Flutter and '
            'Node.js development, testing and documentation, reviewing all '
            'AI-generated code.',
        'Own features from design through deployment, working with '
            'cross-functional and firmware teams.',
      ],
    ),
    ExperienceModel(
      role: 'Software Engineer',
      company: 'Gadgeon Smart Systems Pvt. Ltd.',
      location: 'Kochi, India',
      period: 'Sep 2020 – Sep 2024',
      bullets: [
        'Developed Flutter apps for US- and UK-based clients in smart HVAC, '
            'smart pool, smart home, medical device and warehouse tracking '
            'domains.',
        'Implemented real-time device communication using BLE and MQTT, with '
            'remote configuration and live sensor monitoring.',
        'Integrated REST APIs, Firebase Cloud Messaging, local notifications, '
            'GPS and a payment gateway into production apps.',
        'Integrated C++ path-finding logic into Flutter through FFI to guide '
            'warehouse users to assets.',
        'Worked in Agile teams using Jira, Git and Bitbucket across the full '
            'software development life cycle.',
      ],
    ),
  ];

  static const String educationDegree =
      'Bachelor of Technology (B.Tech), Computer Science and Engineering';
  static const String educationInstitution =
      'Mar Athanasius College of Engineering, Kothamangalam, Kerala, India';
  static const String educationPeriod = '2020';

  // ── Projects ─────────────────────────────────────────
  static const String projectsTitle = "Projects I've built";
  static const String projectsIntro =
      'Apps and backends for healthcare, IoT and industrial clients in the '
      'US and UK.';

  static const List<ProjectModel> projects = [
    ProjectModel(
      title: 'Oncology Wearable Device Platform (iEF)',
      role: 'Full Stack Developer',
      icon: Icons.biotech_outlined,
      highlights: [
        'Built a Flutter Android app that connects to a wearable medical '
            'device over BLE to manage therapy sessions, sync the device '
            'clock and monitor battery status.',
        'Stored session logs offline in SQLite and synced them securely to '
            'an AWS serverless backend handling authentication, device '
            'management and an admin portal.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'flutter_blue_plus (BLE)',
        'Riverpod',
        'SQLite',
        'Node.js',
        'AWS Lambda',
        'API Gateway',
        'Amazon RDS',
        'Amazon S3',
        'CloudWatch',
        'JWT',
        'HTTPS/TLS',
      ],
    ),
    ProjectModel(
      title: 'TestJig – Multi-Tenant Serverless Cloud Platform',
      role: 'Backend Developer',
      icon: Icons.developer_board_outlined,
      highlights: [
        'Built serverless microservices for automated board-level test '
            'execution in electronics manufacturing, with tenant isolation '
            'and high availability.',
        'Implemented license key generation and activation, multi-level user '
            'management with Cognito RBAC, single and batch test-result '
            'ingestion, raw log storage and dashboard reporting.',
      ],
      technologies: [
        'Node.js',
        'AWS Lambda',
        'API Gateway',
        'DynamoDB',
        'Cognito',
        'S3',
        'JWT',
        'RBAC',
      ],
    ),
    ProjectModel(
      title: 'Healthcare IoT Prescription Management Backend',
      role: 'Backend Developer',
      icon: Icons.medication_outlined,
      highlights: [
        'Built secure REST APIs connecting hospital information systems to '
            'LED-enabled medication bins for hospitals and pharmacies.',
        'Delivered real-time visual and audible medication alerts over a '
            'custom TCP binary protocol, protecting PHI with field-level '
            'AES-256 encryption and API-key authentication.',
      ],
      technologies: [
        'Node.js',
        'Express.js',
        'SQLite',
        'REST APIs',
        'Raw TCP Binary Protocol',
        'AES-256',
        'OpenAPI (Swagger)',
      ],
    ),
    ProjectModel(
      title: 'Device Monitor – Flutter IoT App',
      role: 'Senior Flutter Developer',
      icon: Icons.watch_outlined,
      highlights: [
        'Built a single iOS and Android app that connects to BLE and Wi-Fi '
            'devices such as smart bands and sensors, with live readings, '
            '7-day history and alerts.',
        'Designed config-driven white-labeling so each customer gets a '
            'rebranded app and new devices are added without new code.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'Riverpod',
        'universal_ble (BLE)',
        'Wi-Fi',
        'SQLite',
        'flutter_secure_storage',
        'GitHub Actions',
      ],
    ),
    ProjectModel(
      title: 'Smart Pool Management App',
      role: 'Flutter Developer',
      icon: Icons.pool_outlined,
      highlights: [
        'Built an app for a US smart water company to monitor pH, ORP, '
            'temperature and flow rate in real time.',
        'Implemented low-latency BLE and MQTT connectivity for device '
            'communication and remote configuration.',
      ],
      technologies: ['Flutter', 'BLE', 'MQTT', 'REST APIs', 'Local Storage'],
    ),
    ProjectModel(
      title: 'Smart Thermostat Control App 2.0 (RV HVAC)',
      role: 'Developer',
      icon: Icons.thermostat_rounded,
      highlights: [
        'Built climate control, pet safety and automation features for smart '
            'thermostats in recreational vehicles for a US HVAC provider.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'MQTT',
        'REST APIs',
        'GPS',
        'Payment Gateway',
      ],
    ),
    ProjectModel(
      title: 'Warehouse Asset Tracking App',
      role: 'Developer',
      icon: Icons.warehouse_outlined,
      highlights: [
        'Built an app that locates assets inside a warehouse and shows the '
            "shortest path from the user's current location.",
      ],
      technologies: ['Flutter', 'Dart', 'MQTT', 'REST APIs', 'C++ (via FFI)'],
    ),
  ];

  static const List<({String name, String details})> otherProjects = [
    (
      name: 'Smart Health Monitoring App',
      details: 'UK medical smartwatch, Flutter',
    ),
    (
      name: 'Medical Device Monitoring App',
      details: 'Flutter, BLE, local notifications',
    ),
    (name: 'Smart Home Automation App', details: 'Flutter, Firebase Messaging'),
    (name: 'Smart RV Environment Control App v1.0', details: 'Flutter, MQTT'),
    (name: 'Stencil Management App', details: 'iOS, Swift'),
  ];

  // ── Skills ───────────────────────────────────────────
  static const String skillsTitle = 'Tools I work with';
  static const List<({String title, List<String> skills})> skillGroups = [
    (
      title: 'Languages',
      skills: ['Dart', 'JavaScript (Node.js)', 'Swift', 'C++ (via FFI)'],
    ),
    (
      title: 'Mobile',
      skills: [
        'Flutter',
        'Riverpod',
        'iOS (Swift)',
        'Android',
        'Flutter Local Notifications',
        'Firebase Cloud Messaging',
      ],
    ),
    (
      title: 'Device Connectivity / IoT',
      skills: [
        'Bluetooth Low Energy (BLE)',
        'flutter_blue_plus',
        'universal_ble',
        'MQTT',
        'Wi-Fi',
        'Raw TCP Binary Protocol',
        'GPS',
      ],
    ),
    (
      title: 'Backend',
      skills: [
        'Node.js',
        'Express.js',
        'REST APIs',
        'OpenAPI (Swagger)',
        'Serverless Microservices',
        'Multi-Tenant Architecture',
      ],
    ),
    (
      title: 'Cloud (AWS)',
      skills: [
        'AWS Lambda',
        'Amazon API Gateway',
        'Amazon DynamoDB',
        'Amazon Cognito',
        'Amazon S3',
        'Amazon RDS',
        'AWS CloudWatch',
        'Firebase',
      ],
    ),
    (
      title: 'Databases',
      skills: ['Amazon DynamoDB', 'MySQL', 'SQLite', 'Core Data'],
    ),
    (
      title: 'Security',
      skills: [
        'JWT Authentication',
        'Role-Based Access Control (RBAC)',
        'AES-256 Encryption',
        'HTTPS/TLS',
        'flutter_secure_storage',
        'API-Key Authentication',
      ],
    ),
    (
      title: 'AI Coding Tools',
      skills: ['Claude Code', 'Cursor', 'GitHub Copilot'],
    ),
    (
      title: 'Tools & DevOps',
      skills: [
        'Git',
        'GitHub',
        'GitHub Actions',
        'Bitbucket',
        'Jira',
        'Postman',
        'Android Studio',
        'Xcode',
        'Visual Studio Code',
      ],
    ),
    (
      title: 'Methodologies',
      skills: ['Agile', 'Software Development Life Cycle (SDLC)'],
    ),
  ];

  static const List<String> languages = [
    'English (Fluent)',
    'Malayalam (Native)',
  ];

  // ── Contact ──────────────────────────────────────────
  static const String contactTitle = "Let's build something together";
  static const String contactIntro =
      'Building a Flutter app that talks to hardware, or the serverless '
      "backend behind it? I'm always open to discussing new projects and "
      'roles.';

  static const List<({FaIconData icon, String label, String value, String url})>
  contactLinks = [
    (
      icon: FontAwesomeIcons.envelope,
      label: 'Email',
      value: 'nanduvishwanathan@gmail.com',
      url: 'mailto:nanduvishwanathan@gmail.com',
    ),
    (
      icon: FontAwesomeIcons.linkedin,
      label: 'LinkedIn',
      value: 'linkedin.com/in/nanduviswanathan',
      url: 'https://www.linkedin.com/in/nanduviswanathan',
    ),
    (
      icon: FontAwesomeIcons.github,
      label: 'GitHub',
      value: 'github.com/nanduviswanathan',
      url: 'https://github.com/nanduviswanathan',
    ),
    (
      icon: FontAwesomeIcons.phone,
      label: 'Phone',
      value: '+91 99464 21621',
      url: 'tel:+919946421621',
    ),
  ];

  static const String footerText = '© 2026 Nandu Viswanathan';
}
