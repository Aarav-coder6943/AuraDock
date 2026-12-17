import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/app_model.dart';
import '../../data/providers/app_provider.dart';

class EditAppScreen extends ConsumerStatefulWidget {
  final bool editMode;
  final AppModel? existingApp;

  const EditAppScreen({
    super.key,
    this.editMode = false,
    this.existingApp,
  });

  @override
  ConsumerState<EditAppScreen> createState() => _EditAppScreenState();
}

class _EditAppScreenState extends ConsumerState<EditAppScreen> {
  late TextEditingController _nameController;
  late TextEditingController _pathController;
  late String _selectedCategory;
  late IconData _selectedIcon;
  bool _isFavorite = false;
  bool _isPinned = false;

  final List<IconData> _availableIcons = [
    Icons.code_rounded,
    Icons.terminal_rounded,
    Icons.language_rounded,
    Icons.music_note_rounded,
    Icons.movie_rounded,
    Icons.sports_esports_rounded,
    Icons.design_services_rounded,
    Icons.article_rounded,
    Icons.calculate_rounded,
    Icons.settings_rounded,
    Icons.folder_rounded,
    Icons.headset_mic_rounded,
    Icons.android_rounded,
    Icons.photo_rounded,
    Icons.school_rounded,
    Icons.build_rounded,
    Icons.auto_awesome_rounded,
    Icons.palette_rounded,
    Icons.storage_rounded,
    Icons.cloud_rounded,
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existingApp?.name ?? '');
    _pathController = TextEditingController(
      text: widget.existingApp?.executablePath ?? '',
    );
    _selectedCategory = widget.existingApp?.category ?? 'Utilities';
    _selectedIcon = widget.existingApp?.icon ?? Icons.apps;
    _isFavorite = widget.existingApp?.isFavorite ?? false;
    _isPinned = widget.existingApp?.isPinned ?? false;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _pathController.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameController.text.trim();
    final path = _pathController.text.trim();

    if (name.isEmpty || path.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Name and path are required'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    if (widget.editMode && widget.existingApp != null) {
      final updated = widget.existingApp!.copyWith(
        name: name,
        executablePath: path,
        category: _selectedCategory,
        icon: _selectedIcon,
        isFavorite: _isFavorite,
        isPinned: _isPinned,
      );
      ref.read(appsProvider.notifier).updateApp(updated);
    } else {
      final app = AppModel.create(
        name: name,
        executablePath: path,
        icon: _selectedIcon,
        category: _selectedCategory,
        isFavorite: _isFavorite,
        isPinned: _isPinned,
      );
      ref.read(appsProvider.notifier).addApp(app);
    }

    Navigator.of(context).pop();
  }

  void _deleteApp() {
    if (widget.existingApp != null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Delete App'),
          content: Text('Remove "${widget.existingApp!.name}" from launcher?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                ref.read(appsProvider.notifier).removeApp(widget.existingApp!.id);
                Navigator.of(ctx).pop();
                Navigator.of(context).pop();
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEditing = widget.editMode;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Application' : 'Add Application'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          if (isEditing)
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: _deleteApp,
              color: Colors.red.withAlpha(180),
            ),
          TextButton(
            onPressed: _save,
            child: Text(
              isEditing ? 'Update' : 'Add',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [const Color(0xFF0D0D1A), const Color(0xFF1A1A2E)]
                : [const Color(0xFFF5F7FA), const Color(0xFFE4E9F0)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _buildTextField(
              label: 'Application Name',
              hint: 'e.g. Visual Studio Code',
              controller: _nameController,
              icon: Icons.label_rounded,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              label: 'Executable Path',
              hint: 'e.g. C:\\Program Files\\...\\app.exe',
              controller: _pathController,
              icon: Icons.folder_open_rounded,
            ),
            const SizedBox(height: 16),
            _buildCategorySelector(isDark),
            const SizedBox(height: 16),
            _buildIconPicker(isDark),
            const SizedBox(height: 16),
            _buildToggles(isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white54 : Colors.black54,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: isDark ? Colors.white.withAlpha(8) : Colors.white.withAlpha(200),
          ),
          child: TextField(
            controller: controller,
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontSize: 15,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: isDark ? Colors.white24 : Colors.black26,
              ),
              prefixIcon: Icon(icon, size: 20, color: Colors.white38),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategorySelector(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'Category',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white54 : Colors.black54,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: isDark ? Colors.white.withAlpha(8) : Colors.white.withAlpha(200),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedCategory,
              dropdownColor: isDark ? const Color(0xFF1A1A2E) : Colors.white,
              isExpanded: true,
              items: AppConstants.defaultCategories
                  .where((c) => c != 'All')
                  .map((c) => DropdownMenuItem(
                        value: c,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            c,
                            style: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black87,
                            ),
                          ),
                        ),
                      ))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _selectedCategory = v);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconPicker(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'Icon',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white54 : Colors.black54,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: isDark ? Colors.white.withAlpha(8) : Colors.white.withAlpha(200),
          ),
          padding: const EdgeInsets.all(12),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _availableIcons.map((icon) {
              final isSelected = icon.codePoint == _selectedIcon.codePoint;
              return GestureDetector(
                onTap: () => setState(() => _selectedIcon = icon),
                child: AnimatedContainer(
                  duration: AppConstants.animationFast,
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF6C63FF).withAlpha(25)
                        : Colors.white.withAlpha(10),
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected
                        ? Border.all(
                            color: const Color(0xFF6C63FF).withAlpha(80),
                          )
                        : null,
                  ),
                  child: Icon(
                    icon,
                    color: isSelected
                        ? const Color(0xFF6C63FF)
                        : (isDark ? Colors.white54 : Colors.black54),
                    size: 22,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildToggles(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: isDark ? Colors.white.withAlpha(8) : Colors.white.withAlpha(200),
      ),
      child: Column(
        children: [
          SwitchListTile(
            title: Text(
              'Add to Favorites',
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            subtitle: Text(
              'Show in favorites section',
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.white38 : Colors.black45,
              ),
            ),
            value: _isFavorite,
            onChanged: (v) => setState(() => _isFavorite = v),
          ),
          SwitchListTile(
            title: Text(
              'Pin to Dock',
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            subtitle: Text(
              'Show in the dock at the bottom',
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.white38 : Colors.black45,
              ),
            ),
            value: _isPinned,
            onChanged: (v) => setState(() => _isPinned = v),
          ),
        ],
      ),
    );
  }
}
