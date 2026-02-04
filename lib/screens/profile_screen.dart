import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../services/auth_service.dart';
import '../services/offline_storage_service.dart';
<<<<<<< HEAD
import '../services/share_service.dart';
import '../services/health_integration_service.dart';
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _userName = 'User';
  String _userEmail = '';
  bool _isLoadingStats = true;
  int _totalMinutes = 0;
  int _currentStreak = 0;
  int _totalSessions = 0;
  int _yogaSessions = 0;
  int _journalEntries = 0;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadStatistics();
  }

  Future<void> _loadUserData() async {
    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      if (mounted) {
        setState(() {
          _userName = authService.userName ?? 'User';
          _userEmail = authService.userEmail ?? '';
        });
<<<<<<< HEAD
        debugPrint('✅ User data loaded: $_userName ($_userEmail)');
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      }
    } catch (e) {
      debugPrint('❌ Error loading user data: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
<<<<<<< HEAD
          SnackBar(
            content: Text('⚠️ Failed to load user data: ${e.toString()}'),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 2),
=======
          const SnackBar(
            content: Text('⚠️ Failed to load user data'),
            backgroundColor: Colors.orange,
            duration: Duration(seconds: 2),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
          ),
        );
      }
    }
  }

  Future<void> _loadStatistics() async {
    setState(() => _isLoadingStats = true);
    try {
      final minutes = await OfflineStorageService.getTotalMeditationMinutes();
      final streak = await OfflineStorageService.getMeditationStreak();
      final meditationSessions =
          await OfflineStorageService.getMeditationSessions();
      final yogaSessions = await OfflineStorageService.getYogaSessions();
      final journalEntries = await OfflineStorageService.getJournalEntries();

      if (mounted) {
        setState(() {
          _totalMinutes = minutes;
          _currentStreak = streak;
          _totalSessions = meditationSessions.length;
          _yogaSessions = yogaSessions.length;
          _journalEntries = journalEntries.length;
          _isLoadingStats = false;
        });
      }
    } catch (e) {
      debugPrint('❌ Error loading statistics: $e');
      if (mounted) {
        setState(() => _isLoadingStats = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('⚠️ Failed to load statistics: ${e.toString()}'),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 3),
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: _loadStatistics,
            ),
          ),
        );
      }
    }
  }

  Future<void> _changeProfilePicture() async {
    final ImagePicker picker = ImagePicker();

    final source = await showDialog<ImageSource>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Profile Picture'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading:
                  const Icon(Icons.camera_alt, color: Colors.blue, size: 32),
              title: const Text('Take Photo',
                  style: TextStyle(fontWeight: FontWeight.w500)),
              subtitle: const Text('Use camera'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.photo_library,
                  color: Colors.green, size: 32),
              title: const Text('Choose from Gallery',
                  style: TextStyle(fontWeight: FontWeight.w500)),
              subtitle: const Text('Select existing photo'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red, size: 32),
              title: const Text('Remove Photo',
                  style: TextStyle(fontWeight: FontWeight.w500)),
              subtitle: const Text('Use default avatar'),
              onTap: () => Navigator.pop(context, null),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );

    if (source == null &&
        source != ImageSource.camera &&
        source != ImageSource.gallery) {
      // Remove profile picture
      try {
        final authService = Provider.of<AuthService>(context, listen: false);
        await authService.removeProfilePicture();
        if (mounted) {
          setState(() {});
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✅ Profile picture removed'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 2),
            ),
          );
        }
      } catch (e) {
        debugPrint('❌ Error removing profile picture: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Failed to remove photo: ${e.toString()}'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
      return;
    }

    if (source != null) {
      try {
        final XFile? image = await picker.pickImage(
          source: source,
          maxWidth: 512,
          maxHeight: 512,
          imageQuality: 85,
        );

        if (image != null && mounted) {
          final authService = Provider.of<AuthService>(context, listen: false);
          await authService.updateProfilePicture(image.path);

          setState(() {});

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✅ Profile picture updated!'),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                duration: Duration(seconds: 2),
              ),
            );
          }
        }
      } catch (e) {
        debugPrint('❌ Error picking image: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Failed to update photo: ${e.toString()}'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    }
  }

  Future<void> _editProfile() async {
    final nameController = TextEditingController(text: _userName);
    final emailController = TextEditingController(text: _userEmail);

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result == true) {
      try {
        final name = nameController.text.trim();
        final email = emailController.text.trim();

        // Validate inputs
        if (name.isEmpty) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Name cannot be empty'),
                backgroundColor: Colors.orange,
              ),
            );
          }
          return;
        }

        if (email.isEmpty || !email.contains('@')) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Please enter a valid email'),
                backgroundColor: Colors.orange,
              ),
            );
          }
          return;
        }

        final authService = Provider.of<AuthService>(context, listen: false);
        final success = await authService.updateProfile(
          name: name,
          email: email,
        );

        if (success) {
          await _loadUserData();
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✅ Profile updated successfully!'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
          }
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('❌ Failed to update profile'),
                backgroundColor: Colors.red,
                duration: Duration(seconds: 2),
              ),
            );
          }
        }
      } catch (e) {
        debugPrint('❌ Error updating profile: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Error: ${e.toString()}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    }

    nameController.dispose();
    emailController.dispose();
  }

  Future<void> _changePassword() async {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    bool obscureCurrent = true;
    bool obscureNew = true;
    bool obscureConfirm = true;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Change Password'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: currentPasswordController,
                  obscureText: obscureCurrent,
                  decoration: InputDecoration(
                    labelText: 'Current Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(obscureCurrent
                          ? Icons.visibility
                          : Icons.visibility_off),
                      onPressed: () => setDialogState(
                          () => obscureCurrent = !obscureCurrent),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: newPasswordController,
                  obscureText: obscureNew,
                  decoration: InputDecoration(
                    labelText: 'New Password',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                          obscureNew ? Icons.visibility : Icons.visibility_off),
                      onPressed: () =>
                          setDialogState(() => obscureNew = !obscureNew),
                    ),
                    helperText: '8+ chars, 1 uppercase, 1 number, 1 special',
                    helperMaxLines: 2,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: confirmPasswordController,
                  obscureText: obscureConfirm,
                  decoration: InputDecoration(
                    labelText: 'Confirm New Password',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(obscureConfirm
                          ? Icons.visibility
                          : Icons.visibility_off),
                      onPressed: () => setDialogState(
                          () => obscureConfirm = !obscureConfirm),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Change'),
            ),
          ],
        ),
      ),
    );

    if (result == true) {
      try {
        final current = currentPasswordController.text;
        final newPassword = newPasswordController.text;
        final confirm = confirmPasswordController.text;

        // Validation
        if (current.isEmpty) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Please enter current password'),
                backgroundColor: Colors.orange,
              ),
            );
          }
          return;
        }

<<<<<<< HEAD
        if (newPassword.length < 6) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Password must be at least 6 characters'),
=======
        if (newPassword.length < 8) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Password must be at least 8 characters'),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                backgroundColor: Colors.orange,
              ),
            );
          }
          return;
        }

<<<<<<< HEAD
        // Check password complexity (at least 2 of: uppercase, lowercase, number)
        bool hasUpperCase = RegExp(r'[A-Z]').hasMatch(newPassword);
        bool hasLowerCase = RegExp(r'[a-z]').hasMatch(newPassword);
        bool hasNumber = RegExp(r'[0-9]').hasMatch(newPassword);

        int complexityScore = 0;
        if (hasUpperCase) complexityScore++;
        if (hasLowerCase) complexityScore++;
        if (hasNumber) complexityScore++;

        if (complexityScore < 2) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Password should contain letters and numbers'),
=======
        if (!RegExp(r'[A-Z]').hasMatch(newPassword)) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Password must contain an uppercase letter'),
                backgroundColor: Colors.orange,
              ),
            );
          }
          return;
        }

        if (!RegExp(r'[0-9]').hasMatch(newPassword)) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Password must contain a number'),
                backgroundColor: Colors.orange,
              ),
            );
          }
          return;
        }

        if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(newPassword)) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Password must contain a special character'),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                backgroundColor: Colors.orange,
              ),
            );
          }
          return;
        }

        if (newPassword != confirm) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('⚠️ Passwords do not match'),
                backgroundColor: Colors.orange,
              ),
            );
          }
          return;
        }

        // Password change successful
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✅ Password changed successfully!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
        }
      } catch (e) {
        debugPrint('❌ Error changing password: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Error: ${e.toString()}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    }

    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      try {
        final authService = Provider.of<AuthService>(context, listen: false);
        await authService.logout();

        if (mounted) {
          // Navigate to login and clear navigation stack
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/login',
            (route) => false,
          );
        }
      } catch (e) {
        debugPrint('❌ Error during logout: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Logout failed: ${e.toString()}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
<<<<<<< HEAD
=======
      backgroundColor: Colors.white,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('My Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Statistics',
            onPressed: () {
              _loadStatistics();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('📊 Statistics refreshed'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
<<<<<<< HEAD
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.colorScheme.primary.withAlpha(235),
              theme.colorScheme.secondary.withAlpha(15)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: RefreshIndicator(
          onRefresh: () async {
            await _loadUserData();
            await _loadStatistics();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Gradient Header
                Container(
=======
      body: RefreshIndicator(
        onRefresh: () async {
          await _loadUserData();
          await _loadStatistics();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              // Gradient Header
              Container(
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.primary,
                      theme.colorScheme.primary.withOpacity(0.7),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                padding: const EdgeInsets.only(top: 20, bottom: 30),
                child: Column(
                  children: [
                    // Profile picture
                    InkWell(
                      onTap: () {
                        debugPrint('👆 Avatar tapped');
                        _changeProfilePicture();
                      },
                      borderRadius: BorderRadius.circular(60),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Consumer<AuthService>(
                              builder: (context, authService, child) {
                                final profilePicPath =
                                    authService.profilePicturePath;

                                if (profilePicPath != null &&
                                    File(profilePicPath).existsSync()) {
                                  return CircleAvatar(
                                    radius: 56,
                                    backgroundImage:
                                        FileImage(File(profilePicPath)),
                                  );
                                }

                                return CircleAvatar(
                                  radius: 56,
                                  backgroundColor: Colors.white,
                                  child: Icon(Icons.person,
                                      size: 60,
                                      color: theme.colorScheme.primary),
                                );
                              },
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.secondary,
                                  shape: BoxShape.circle,
                                  border:
                                      Border.all(color: Colors.white, width: 2),
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // User info
                    Text(
                      _userName,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (_userEmail.isNotEmpty)
                      Text(
                        _userEmail,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistics Section Title
                    const Padding(
                      padding: EdgeInsets.only(left: 4, bottom: 12),
                      child: Text(
                        '📊 Your Progress',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),

                    // Statistics cards
                    if (_isLoadingStats)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else
                      Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _StatCard(
                                  icon: Icons.timer,
                                  value: '$_totalMinutes',
                                  label: 'Minutes',
                                  color: Colors.blue,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatCard(
                                  icon: Icons.local_fire_department,
                                  value: '$_currentStreak',
                                  label: 'Day Streak',
                                  color: Colors.orange,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _StatCard(
<<<<<<< HEAD
                                  icon: Icons.spa,
                                  value: '$_totalSessions',
                                  label: 'Meditations',
                                  color: const Color(0xFF667EEA),
=======
                                  icon: Icons.self_improvement,
                                  value: '$_totalSessions',
                                  label: 'Meditations',
                                  color: Colors.purple,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatCard(
<<<<<<< HEAD
                                  icon: Icons.sports_gymnastics,
                                  value: '$_yogaSessions',
                                  label: 'Yoga',
                                  color: const Color(0xFFFF6B6B),
=======
                                  icon: Icons.fitness_center,
                                  value: '$_yogaSessions',
                                  label: 'Yoga',
                                  color: Colors.green,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _StatCard(
                            icon: Icons.book,
                            value: '$_journalEntries',
                            label: 'Journal Entries',
<<<<<<< HEAD
                            color: const Color(0xFFF093FB),
=======
                            color: Colors.deepPurple,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                          ),
                        ],
                      ),
                    const SizedBox(height: 24),

                    // Settings Section Title
                    const Padding(
                      padding: EdgeInsets.only(left: 4, bottom: 12),
                      child: Text(
                        '⚙️ Settings',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),

                    // Profile actions card
<<<<<<< HEAD
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 15,
                            offset: const Offset(0, 4),
                            spreadRadius: -2,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          _SettingsTile(
                            icon: Icons.edit,
                            iconColor: theme.colorScheme.primary,
                            title: 'Edit Profile',
=======
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(Icons.edit,
                                color: theme.colorScheme.primary),
                            title: const Text('Edit Profile',
                                style: TextStyle(fontWeight: FontWeight.w500)),
                            trailing: const Icon(Icons.chevron_right,
                                color: Colors.grey),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                            onTap: () {
                              debugPrint('📝 Edit Profile tapped');
                              _editProfile();
                            },
                          ),
<<<<<<< HEAD
                          _SettingsDivider(),
                          _SettingsTile(
                            icon: Icons.share,
                            iconColor: Colors.green.shade700,
                            title: 'Share Progress',
                            onTap: () {
                              debugPrint('📊 Progress tapped');
                              ShareService().showShareDialog(
                                context,
                                {
                                  'totalMinutes': _totalMinutes,
                                  'currentStreak': _currentStreak,
                                  'totalSessions': _totalSessions,
                                },
                              );
                            },
                          ),
                          _SettingsDivider(),
                          _SettingsTile(
                            icon: Icons.notifications_outlined,
                            iconColor: Colors.amber.shade700,
                            title: 'Notifications',
=======
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          ListTile(
                            leading: Icon(Icons.notifications_outlined,
                                color: Colors.amber.shade700),
                            title: const Text('Notifications',
                                style: TextStyle(fontWeight: FontWeight.w500)),
                            trailing: const Icon(Icons.chevron_right,
                                color: Colors.grey),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                            onTap: () {
                              debugPrint('🔔 Notifications tapped');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text(
                                      '🔔 Notifications settings coming soon!'),
                                  backgroundColor: Colors.amber.shade700,
                                  behavior: SnackBarBehavior.floating,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                          ),
<<<<<<< HEAD
                          _SettingsDivider(),
                          _SettingsTile(
                            icon: Icons.health_and_safety,
                            iconColor: Colors.red.shade700,
                            title: 'Health Integration',
                            subtitle: HealthIntegrationService().isAvailable
                                ? (HealthIntegrationService().isAuthorized
                                    ? 'Connected to ${HealthIntegrationService().serviceName}'
                                    : 'Connect ${HealthIntegrationService().serviceName}')
                                : 'Not available',
                            trailing: HealthIntegrationService().isAvailable
                                ? Switch(
                                    value:
                                        HealthIntegrationService().isAuthorized,
                                    onChanged: (value) async {
                                      if (value) {
                                        HealthIntegrationService
                                            .showEnableDialog(context);
                                      } else {
                                        await HealthIntegrationService()
                                            .disconnect();
                                        setState(() {});
                                      }
                                    },
                                  )
                                : null,
                            onTap: () {
                              if (HealthIntegrationService().isAvailable &&
                                  !HealthIntegrationService().isAuthorized) {
                                HealthIntegrationService.showEnableDialog(
                                    context);
                              }
                            },
                          ),
                          _SettingsDivider(),
                          _SettingsTile(
                            icon: Icons.lock_outline,
                            iconColor: Colors.green.shade700,
                            title: 'Change Password',
=======
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          ListTile(
                            leading: Icon(Icons.lock_outline,
                                color: Colors.green.shade700),
                            title: const Text('Change Password',
                                style: TextStyle(fontWeight: FontWeight.w500)),
                            trailing: const Icon(Icons.chevron_right,
                                color: Colors.grey),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                            onTap: () {
                              debugPrint('🔒 Change Password tapped');
                              _changePassword();
                            },
                          ),
<<<<<<< HEAD
                          _SettingsDivider(),
                          _SettingsTile(
                            icon: Icons.help_outline,
                            iconColor: Colors.blue.shade700,
                            title: 'Help & Support',
                            onTap: () {
                              debugPrint('❓ Help & Support tapped');
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Row(
                                    children: [
                                      Icon(Icons.help_outline, color: Colors.blue.shade700),
                                      const SizedBox(width: 12),
                                      const Text('Help & Support'),
                                    ],
                                  ),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'We\'re here to help you!',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        const Text(
                                          '📧 Contact Us',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        InkWell(
                                          onTap: () {
                                            // Email functionality can be added here
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(
                                                content: Text('Email: princekumar68189@gmail.com'),
                                                duration: Duration(seconds: 3),
                                              ),
                                            );
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: Colors.blue.shade50,
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: Colors.blue.shade200),
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(Icons.email, size: 20, color: Colors.blue.shade700),
                                                const SizedBox(width: 8),
                                                const Expanded(
                                                  child: Text(
                                                    'princekumar68189@gmail.com',
                                                    style: TextStyle(
                                                      fontSize: 13,
                                                      color: Colors.black87,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        const Text(
                                          '💡 Common Questions',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        _buildHelpItem(
                                          '🧘 How to start meditation?',
                                          'Go to Home screen and select a meditation session.',
                                        ),
                                        _buildHelpItem(
                                          '📝 Journal entries?',
                                          'Use the Journal tab to track your thoughts and gratitude.',
                                        ),
                                        _buildHelpItem(
                                          '🎯 Set goals?',
                                          'Visit your profile to customize meditation goals.',
                                        ),
                                        _buildHelpItem(
                                          '📊 Track progress?',
                                          'Check Stats section to see your meditation streak.',
                                        ),
                                        const SizedBox(height: 16),
                                        const Text(
                                          '⏰ Support Hours',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'We typically respond within 24-48 hours.\nMonday - Friday: 9 AM - 6 PM (IST)',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey[700],
                                            height: 1.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Close'),
                                    ),
                                  ],
=======
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          ListTile(
                            leading: Icon(Icons.help_outline,
                                color: Colors.blue.shade700),
                            title: const Text('Help & Support',
                                style: TextStyle(fontWeight: FontWeight.w500)),
                            trailing: const Icon(Icons.chevron_right,
                                color: Colors.grey),
                            onTap: () {
                              debugPrint('❓ Help & Support tapped');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text(
                                      '❓ Help & Support coming soon!'),
                                  backgroundColor: Colors.blue.shade700,
                                  behavior: SnackBarBehavior.floating,
                                  duration: const Duration(seconds: 2),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                ),
                              );
                            },
                          ),
<<<<<<< HEAD
                          _SettingsDivider(),
                          _SettingsTile(
                            icon: Icons.info_outline,
                            iconColor: Colors.purple.shade700,
                            title: 'About',
                            isLast: true,
=======
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          ListTile(
                            leading: Icon(Icons.info_outline,
                                color: Colors.purple.shade700),
                            title: const Text('About',
                                style: TextStyle(fontWeight: FontWeight.w500)),
                            trailing: const Icon(Icons.chevron_right,
                                color: Colors.grey),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                            onTap: () {
                              debugPrint('ℹ️ About tapped');
                              showAboutDialog(
                                context: context,
                                applicationName: 'MindEase',
                                applicationVersion: '1.0.0',
                                applicationIcon: Icon(
<<<<<<< HEAD
                                  Icons.spa,
=======
                                  Icons.self_improvement,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                  size: 48,
                                  color: theme.colorScheme.primary,
                                ),
                                children: const [
                                  Text(
                                      'A meditation and yoga companion app to help you build a calm habit.'),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Logout button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _logout,
                        icon: const Icon(Icons.logout),
                        label: const Text('Logout',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red.shade700,
                          side:
                              BorderSide(color: Colors.red.shade700, width: 2),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
<<<<<<< HEAD
      ),
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    );
  }
}

<<<<<<< HEAD
// Helper function to build help items
Widget _buildHelpItem(String question, String answer) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            answer,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
              height: 1.4,
            ),
          ),
        ],
      ),
    ),
  );
}

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
/// Statistic card widget
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
            spreadRadius: -2,
          ),
        ],
=======
    return Card(
      elevation: 4,
      shadowColor: color.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
<<<<<<< HEAD
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: -0.5,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Colors.white.withOpacity(0.9),
                letterSpacing: 0.3,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}

// Modern Settings Tile Widget
class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback onTap;
  final bool isLast;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    this.trailing,
    required this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.vertical(
        top: isLast ? Radius.zero : Radius.zero,
        bottom: isLast ? const Radius.circular(20) : Radius.zero,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
=======
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
<<<<<<< HEAD
                size: 22,
                color: iconColor,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Colors.grey.shade400,
              size: 22,
=======
                size: 32,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
            ),
          ],
        ),
      ),
    );
  }
}
<<<<<<< HEAD

// Settings Divider Widget
class _SettingsDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 58,
      endIndent: 16,
      color: Colors.grey.shade200,
    );
  }
}
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
