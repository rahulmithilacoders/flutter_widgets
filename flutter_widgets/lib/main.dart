import 'package:flutter/material.dart';
import 'package:flutter_widgets/widgets/elegant_button.dart' hide ButtonStyle;
import 'package:flutter_widgets/widgets/elegant_card.dart';
import 'package:flutter_widgets/widgets/elegant_input.dart';
import 'package:flutter_widgets/widgets/elegant_loading.dart';
import 'package:flutter_widgets/widgets/profile_avatar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Elegant Widgets Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const WidgetDemoPage(),
    );
  }
}

class WidgetDemoPage extends StatefulWidget {
  const WidgetDemoPage({super.key});

  @override
  State<WidgetDemoPage> createState() => _WidgetDemoPageState();
}

class _WidgetDemoPageState extends State<WidgetDemoPage> {
  bool isLoading = false;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elegant Widgets Demo'),
        backgroundColor: Colors.blue.shade50,
      ),
      body: LoadingOverlay(
        isLoading: isLoading,
        loadingWidget: const ElegantLoading(
          style: LoadingStyle.wave,
          message: 'Processing...',
          showBackground: true,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Profile Avatars'),
              _buildAvatarSection(),
              const SizedBox(height: 32),
              _buildSectionTitle('Elegant Cards'),
              _buildCardSection(),
              const SizedBox(height: 32),
              _buildSectionTitle('Buttons'),
              _buildButtonSection(),
              const SizedBox(height: 32),
              _buildSectionTitle('Input Fields'),
              _buildInputSection(),
              const SizedBox(height: 32),
              _buildSectionTitle('Loading States'),
              _buildLoadingSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildAvatarSection() {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        const ProfileAvatar(
          initials: 'JD',
          size: AvatarSize.small,
          showBorder: true,
        ),
        const ProfileAvatar(
          initials: 'AB',
          size: AvatarSize.medium,
          showOnlineIndicator: true,
          isOnline: true,
          backgroundColor: Colors.purple,
          textColor: Colors.white,
        ),
        ProfileAvatar(
          initials: 'XY',
          size: AvatarSize.large,
          badge: const NotificationBadge(count: 5),
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Avatar with badge tapped!')),
          ),
        ),
        const ProfileAvatar(
          size: AvatarSize.extraLarge,
          placeholderIcon: Icons.person,
          showBorder: true,
          borderColor: Colors.green,
        ),
      ],
    );
  }

  Widget _buildCardSection() {
    return Column(
      children: [
        ElegantCard(
          elevation: 4.0,
          borderRadius: const BorderRadius.all(Radius.circular(16.0)),
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Card tapped!')),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome Card',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                  'This is an elegant card with hover effects and customizable styling.'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ElegantCard(
          elevation: 0,
          border: Border.all(color: Colors.blue.shade200),
          backgroundColor: Colors.blue.shade50,
          child: const Row(
            children: [
              Icon(Icons.info, color: Colors.blue),
              SizedBox(width: 12),
              Expanded(
                child: Text('This is an info card with custom styling.'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildButtonSection() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        ElegantButton(
          text: 'Primary',
          onPressed: () => _showSnackBar('Primary button pressed!'),
        ),
        ElegantButton(
          text: 'Secondary',
          style: ElegantButtonStyle.secondary,
          icon: Icons.star,
          onPressed: () => _showSnackBar('Secondary button pressed!'),
        ),
        ElegantButton(
          text: 'Outline',
          style: ElegantButtonStyle.outline,
          onPressed: () => _showSnackBar('Outline button pressed!'),
        ),
        ElegantButton(
          text: 'Ghost',
          style: ElegantButtonStyle.ghost,
          icon: Icons.visibility,
          iconRight: true,
          onPressed: () => _showSnackBar('Ghost button pressed!'),
        ),
        ElegantButton(
          text: 'Danger',
          style: ElegantButtonStyle.danger,
          icon: Icons.delete,
          onPressed: () => _showSnackBar('Danger button pressed!'),
        ),
        const ElegantButton(
          text: 'Loading',
          isLoading: true,
        ),
      ],
    );
  }

  Widget _buildInputSection() {
    return Column(
      children: [
        ElegantInput(
          label: 'Email Address',
          hint: 'Enter your email',
          controller: emailController,
          prefixIcon: Icons.email,
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value?.isEmpty ?? true) return 'Email is required';
            if (!value!.contains('@')) return 'Invalid email format';
            return null;
          },
        ),
        const SizedBox(height: 16),
        ElegantInput(
          label: 'Password',
          hint: 'Enter your password',
          controller: passwordController,
          obscureText: true,
          prefixIcon: Icons.lock,
          style: InputStyle.filled,
          validator: (value) {
            if (value?.isEmpty ?? true) return 'Password is required';
            if (value!.length < 6)
              return 'Password must be at least 6 characters';
            return null;
          },
        ),
        const SizedBox(height: 16),
        const ElegantInput(
          label: 'Bio',
          hint: 'Tell us about yourself...',
          maxLines: 3,
          style: InputStyle.outlined,
          helperText: 'Optional field',
        ),
      ],
    );
  }

  Widget _buildLoadingSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                const ElegantLoading(style: LoadingStyle.circular),
                const SizedBox(height: 8),
                Text('Circular', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            Column(
              children: [
                const ElegantLoading(style: LoadingStyle.dots),
                const SizedBox(height: 8),
                Text('Dots', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            Column(
              children: [
                const ElegantLoading(style: LoadingStyle.pulse, size: 30),
                const SizedBox(height: 8),
                Text('Pulse', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            Column(
              children: [
                const ElegantLoading(style: LoadingStyle.wave),
                const SizedBox(height: 8),
                Text('Wave', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        const ElegantLoading(
          style: LoadingStyle.linear,
          message: 'Loading data...',
        ),
        const SizedBox(height: 24),
        ElegantButton(
          text: 'Toggle Full Screen Loading',
          style: ElegantButtonStyle.outline,
          onPressed: () {
            setState(() {
              isLoading = !isLoading;
            });
            if (isLoading) {
              Future.delayed(const Duration(seconds: 3), () {
                if (mounted) {
                  setState(() {
                    isLoading = false;
                  });
                }
              });
            }
          },
        ),
      ],
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
