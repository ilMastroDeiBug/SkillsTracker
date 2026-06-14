import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../domain/entities/project.dart';

/// Productivity module card — project selection, hours, learned notes, improvements.
/// Uses indigo accent. Supports multiple project logs per day.
class ProductivityCard extends StatelessWidget {
  final List<ProductivityEntryData> entries;
  final List<Project> projects;
  final void Function(String projectId) onAddEntry;
  final void Function(int index) onRemoveEntry;
  final void Function(int index,
      {double? hours, String? learned, String? improvements}) onEntryChanged;
  final void Function(String name) onCreateProject;

  const ProductivityCard({
    super.key,
    required this.entries,
    required this.projects,
    required this.onAddEntry,
    required this.onRemoveEntry,
    required this.onEntryChanged,
    required this.onCreateProject,
  });

  @override
  Widget build(BuildContext context) {
    return AppTheme.glassContainer(
      padding: const EdgeInsets.all(AppTheme.spacingMd + 4),
      decoration: AppTheme.accentCardDecoration(AppTheme.accentProductivity)
          .copyWith(
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
      ),
      blurAmount: 16.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color:
                      AppTheme.accentProductivity.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: const Icon(
                  Icons.terminal_rounded,
                  color: AppTheme.accentProductivity,
                  size: 18,
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm + 4),
              Text(
                'Produttivita',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.accentProductivity,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
              ),
              const Spacer(),
              _AddProjectButton(
                projects: projects,
                onSelectProject: onAddEntry,
                onCreateProject: onCreateProject,
              ),
            ],
          ),

          if (entries.isEmpty)
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: AppTheme.spacingLg),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.terminal_rounded,
                        size: 32,
                        color: AppTheme.textHint.withValues(alpha: 0.3)),
                    const SizedBox(height: AppTheme.spacingSm),
                    Text(
                      'Seleziona un progetto per iniziare',
                      style: TextStyle(
                        color: AppTheme.textHint,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ...entries.asMap().entries.map((e) {
            final index = e.key;
            final entry = e.value;
            return _ProductivityEntryBlock(
              index: index,
              entry: entry,
              onRemove: () => onRemoveEntry(index),
              onChanged: ({double? hours, String? learned,
                      String? improvements}) =>
                  onEntryChanged(index,
                      hours: hours,
                      learned: learned,
                      improvements: improvements),
            );
          }),
        ],
      ),
    );
  }
}

class _AddProjectButton extends StatelessWidget {
  final List<Project> projects;
  final void Function(String projectId) onSelectProject;
  final void Function(String name) onCreateProject;

  const _AddProjectButton({
    required this.projects,
    required this.onSelectProject,
    required this.onCreateProject,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showProjectPicker(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: AppTheme.accentProductivity.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          border: Border.all(
            color: AppTheme.accentProductivity.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add_rounded,
                size: 14, color: AppTheme.accentProductivity),
            const SizedBox(width: 4),
            Text(
              'Progetto',
              style: TextStyle(
                color: AppTheme.accentProductivity,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showProjectPicker(BuildContext context) {
    final nameController = TextEditingController();

    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(AppTheme.radiusXl)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(AppTheme.spacingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Seleziona progetto',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppTheme.spacingMd),

            // Existing projects
            if (projects.isNotEmpty) ...[
              ...projects.map((p) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppTheme.accentProductivity,
                      ),
                    ),
                    title: Text(p.name,
                        style:
                            const TextStyle(color: AppTheme.textPrimary)),
                    onTap: () {
                      onSelectProject(p.id);
                      Navigator.pop(ctx);
                    },
                  )),
              const Divider(color: AppTheme.divider),
            ],

            // Create new
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: nameController,
                    style:
                        const TextStyle(color: AppTheme.textPrimary),
                    decoration: const InputDecoration(
                      hintText: 'Nuovo progetto...',
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.spacingSm),
                GestureDetector(
                  onTap: () {
                    if (nameController.text.isNotEmpty) {
                      onCreateProject(nameController.text);
                      Navigator.pop(ctx);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppTheme.accentProductivity,
                      borderRadius:
                          BorderRadius.circular(AppTheme.radiusSm),
                    ),
                    child: const Text(
                      'Crea',
                      style: TextStyle(
                        color: AppTheme.background,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacingMd),
          ],
        ),
      ),
    );
  }
}

class _ProductivityEntryBlock extends StatelessWidget {
  final int index;
  final ProductivityEntryData entry;
  final VoidCallback onRemove;
  final void Function(
      {double? hours,
      String? learned,
      String? improvements}) onChanged;

  const _ProductivityEntryBlock({
    required this.index,
    required this.entry,
    required this.onRemove,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: AppTheme.spacingMd),
      padding: const EdgeInsets.all(AppTheme.spacingSm + 4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.borderSubtle, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project name + remove
          Row(
            children: [
              Icon(Icons.folder_open_rounded,
                  size: 14, color: AppTheme.accentProductivity),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  entry.projectName,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onRemove,
                child: Icon(Icons.close_rounded,
                    size: 18, color: AppTheme.textHint),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingSm + 4),

          // Hours
          Row(
            children: [
              const Text('Ore dedicate',
                  style: TextStyle(
                      color: AppTheme.textHint,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
              const SizedBox(width: AppTheme.spacingSm),
              SizedBox(
                width: 60,
                height: 30,
                child: TextField(
                  keyboardType: const TextInputType.numberWithOptions(
                      decimal: true),
                  controller: TextEditingController(
                      text: entry.hours?.toStringAsFixed(1) ?? ''),
                  onChanged: (v) =>
                      onChanged(hours: double.tryParse(v)),
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 6),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide:
                          const BorderSide(color: AppTheme.borderSubtle),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide:
                          const BorderSide(color: AppTheme.borderSubtle),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: const BorderSide(
                          color: AppTheme.accentProductivity, width: 1),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              const Text('h',
                  style:
                      TextStyle(color: AppTheme.textHint, fontSize: 12)),
            ],
          ),
          const SizedBox(height: AppTheme.spacingSm),

          // Learned notes
          _SmallNotesField(
            label: 'Cosa hai imparato',
            value: entry.learned,
            onChanged: (v) => onChanged(learned: v),
          ),
          const SizedBox(height: AppTheme.spacingSm),

          // Improvements notes
          _SmallNotesField(
            label: 'Miglioramenti',
            value: entry.improvements,
            onChanged: (v) => onChanged(improvements: v),
          ),
        ],
      ),
    );
  }
}

class _SmallNotesField extends StatelessWidget {
  final String label;
  final String value;
  final ValueChanged<String> onChanged;

  const _SmallNotesField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                color: AppTheme.textHint,
                fontSize: 11,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        TextField(
          maxLines: 2,
          minLines: 1,
          controller: TextEditingController.fromValue(
            TextEditingValue(
              text: value,
              selection:
                  TextSelection.collapsed(offset: value.length),
            ),
          ),
          onChanged: onChanged,
          style: const TextStyle(
              color: AppTheme.textPrimary, fontSize: 13, height: 1.4),
          decoration: InputDecoration(
            hintText: 'Scrivi qui...',
            hintStyle: TextStyle(
              color: AppTheme.textHint.withValues(alpha: 0.3),
              fontSize: 13,
            ),
            isDense: true,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            filled: true,
            fillColor: AppTheme.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide:
                  const BorderSide(color: AppTheme.borderSubtle),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide:
                  const BorderSide(color: AppTheme.borderSubtle),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(
                  color: AppTheme.accentProductivity, width: 1),
            ),
          ),
        ),
      ],
    );
  }
}

/// Simplified data class for productivity widget communication.
class ProductivityEntryData {
  final String projectName;
  final double? hours;
  final String learned;
  final String improvements;

  const ProductivityEntryData({
    required this.projectName,
    this.hours,
    this.learned = '',
    this.improvements = '',
  });
}
