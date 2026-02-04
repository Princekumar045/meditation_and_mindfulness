import 'package:flutter/material.dart';
import '../services/offline_storage_service.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

<<<<<<< HEAD
class _JournalScreenState extends State<JournalScreen> with SingleTickerProviderStateMixin {
  List<Map<String, dynamic>> _allEntries = [];
  List<Map<String, dynamic>> _filteredEntries = [];
  bool _isLoading = true;
  String _searchQuery = '';
  String? _filterMood;
  bool _showGratitudeOnly = false;
  DateTime? _filterDate;
  late TabController _tabController;

  final List<String> _moods = ['Happy', 'Calm', 'Grateful', 'Anxious', 'Sad', 'Neutral'];
  final List<String> _gratitudePrompts = [
    'What made you smile today?',
    'Who are you grateful for and why?',
    'What\'s something good that happened recently?',
    'What\'s a simple pleasure you enjoyed today?',
    'What\'s one thing you\'re looking forward to?',
    'What achievement are you proud of?',
    'What lesson did you learn recently?',
    'What aspect of your health are you grateful for?',
  ];

  final List<String> months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
=======
class _JournalScreenState extends State<JournalScreen> {
  List<Map<String, dynamic>> _entries = [];
  bool _isLoading = true;
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
    _tabController = TabController(length: 2, vsync: this);
    _loadEntries();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadEntries() async {
    setState(() => _isLoading = true);
    try {
      final entries = await OfflineStorageService.getJournalEntriesWithIndex();
      if (mounted) {
        setState(() {
          _allEntries = entries;
          _applyFilters();
=======
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    setState(() => _isLoading = true);
    try {
      final entries = await OfflineStorageService.getJournalEntries();
      if (mounted) {
        setState(() {
          _entries = entries;
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading journal entries: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

<<<<<<< HEAD
  void _applyFilters() {
    _filteredEntries = _allEntries.where((entry) {
      // Search filter
      if (_searchQuery.isNotEmpty) {
        final content = (entry['content'] as String).toLowerCase();
        if (!content.contains(_searchQuery.toLowerCase())) {
          return false;
        }
      }

      // Mood filter
      if (_filterMood != null) {
        if (entry['mood'] != _filterMood) {
          return false;
        }
      }

      // Gratitude filter
      if (_showGratitudeOnly) {
        if (entry['isGratitude'] != true) {
          return false;
        }
      }

      // Date filter
      if (_filterDate != null) {
        final entryDate = DateTime.parse(entry['timestamp'] as String);
        if (entryDate.year != _filterDate!.year ||
            entryDate.month != _filterDate!.month ||
            entryDate.day != _filterDate!.day) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  Future<void> _addOrEditEntry({Map<String, dynamic>? existingEntry, int? hiveIndex}) async {
    final contentController = TextEditingController(
      text: existingEntry?['content'] as String?,
    );
    String selectedMood = existingEntry?['mood'] as String? ?? 'Calm';
    bool isGratitude = existingEntry?['isGratitude'] as bool? ?? false;
    String? selectedPrompt;
=======
  Future<void> _addEntry() async {
    final contentController = TextEditingController();
    String selectedMood = 'Calm';
    final moods = ['Happy', 'Calm', 'Grateful', 'Anxious', 'Sad', 'Neutral'];
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

    final result = await showDialog<Map<String, dynamic>?>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
<<<<<<< HEAD
            return Focus(
              skipTraversal: true,
              canRequestFocus: false,
              child: AlertDialog(
              title: Text(existingEntry == null ? 'New Journal Entry' : 'Edit Journal Entry'),
=======
            return AlertDialog(
              title: const Text('New Journal Entry'),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
<<<<<<< HEAD
                    // Gratitude toggle
                    CheckboxListTile(
                      title: const Text('🙏 Gratitude Entry'),
                      subtitle: const Text('Mark this as a gratitude entry'),
                      value: isGratitude,
                      onChanged: (value) {
                        setDialogState(() {
                          isGratitude = value ?? false;
                          if (isGratitude) {
                            selectedMood = 'Grateful';
                          }
                        });
                      },
                      contentPadding: EdgeInsets.zero,
                    ),
                    
                    // Gratitude prompts
                    if (isGratitude) ...[
                      const SizedBox(height: 8),
                      const Text('Choose a prompt (optional):',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black87)),
                      const SizedBox(height: 8),
                      Container(
                        height: 100,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ListView.builder(
                          itemCount: _gratitudePrompts.length,
                          itemBuilder: (context, index) {
                            final prompt = _gratitudePrompts[index];
                            final isSelected = selectedPrompt == prompt;
                            return ListTile(
                              dense: true,
                              title: Text(
                                prompt,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: isSelected ? Theme.of(context).primaryColor : null,
                                ),
                              ),
                              selected: isSelected,
                              onTap: () {
                                setDialogState(() {
                                  selectedPrompt = prompt;
                                  if (contentController.text.isEmpty) {
                                    contentController.text = '$prompt\n\n';
                                    contentController.selection = TextSelection.fromPosition(
                                      TextPosition(offset: contentController.text.length),
                                    );
                                  }
                                });
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Mood selector
                    const Text('How are you feeling?',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
=======
                    const Text('How are you feeling?', 
                        style: TextStyle(fontWeight: FontWeight.bold)),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
<<<<<<< HEAD
                      children: _moods.map((mood) {
                        final isSelected = mood == selectedMood;
                        return ChoiceChip(
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(_getMoodEmoji(mood)),
                              const SizedBox(width: 4),
                              Text(mood),
                            ],
                          ),
=======
                      children: moods.map((mood) {
                        final isSelected = mood == selectedMood;
                        return ChoiceChip(
                          label: Text(mood),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) {
                              setDialogState(() {
                                selectedMood = mood;
                              });
                            }
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
<<<<<<< HEAD
                    
                    // Content field
                    const Text('What\'s on your mind?',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: contentController,
                      maxLines: 8,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                      ),
                      decoration: InputDecoration(
                        hintText: isGratitude 
                            ? 'Write what you\'re grateful for...'
                            : 'Write your thoughts here...',
                        hintStyle: TextStyle(color: Colors.grey[400]),
                        border: const OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      autofocus: true,
=======
                    const Text('What\'s on your mind?', 
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: contentController,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        hintText: 'Write your thoughts here...',
                        border: OutlineInputBorder(),
                      ),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, null),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (contentController.text.trim().isNotEmpty) {
                      Navigator.pop(context, {
                        'content': contentController.text.trim(),
                        'mood': selectedMood,
<<<<<<< HEAD
                        'isGratitude': isGratitude,
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please write something')),
                      );
                    }
                  },
<<<<<<< HEAD
                  child: Text(existingEntry == null ? 'Save' : 'Update'),
                ),
              ],
            ),
=======
                  child: const Text('Save'),
                ),
              ],
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
            );
          },
        );
      },
    );

<<<<<<< HEAD
    // Dispose controller after dialog animation completes
    // Use a small delay to ensure dialog is fully closed and no longer using the controller
    Future.delayed(const Duration(milliseconds: 100), () {
      contentController.dispose();
    });

    if (result != null) {
      try {
        if (existingEntry == null) {
          // Add new entry
          await OfflineStorageService.saveJournalEntry(
            content: result['content'] as String,
            timestamp: DateTime.now(),
            mood: result['mood'] as String,
            isGratitude: result['isGratitude'] as bool? ?? false,
          );
          debugPrint('✅ Journal entry saved');
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('💾 Journal entry saved!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        } else {
          // Update existing entry
          await OfflineStorageService.updateJournalEntry(
            index: hiveIndex!,
            content: result['content'] as String,
            timestamp: DateTime.parse(existingEntry['timestamp'] as String),
            mood: result['mood'] as String,
            isGratitude: result['isGratitude'] as bool? ?? false,
          );
          debugPrint('✅ Journal entry updated');
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✏️ Journal entry updated!'),
                backgroundColor: Colors.blue,
              ),
            );
          }
        }
        _loadEntries();
=======
    if (result != null) {
      try {
        await OfflineStorageService.saveJournalEntry(
          content: result['content'] as String,
          timestamp: DateTime.now(),
          mood: result['mood'] as String,
        );
        debugPrint('✅ Journal entry saved');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('💾 Journal entry saved!'),
              backgroundColor: Colors.green,
            ),
          );
          _loadEntries();
        }
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      } catch (e) {
        debugPrint('❌ Error saving journal entry: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to save entry: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
<<<<<<< HEAD
=======

    contentController.dispose();
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  }

  String _formatDate(String isoString) {
    final date = DateTime.parse(isoString);
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today at ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
<<<<<<< HEAD
      return 'Yesterday at ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
=======
      return 'Yesterday';
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  String _getMoodEmoji(String? mood) {
    switch (mood?.toLowerCase()) {
<<<<<<< HEAD
      case 'happy':
        return '😊';
      case 'calm':
        return '😌';
      case 'grateful':
        return '🙏';
      case 'anxious':
        return '😰';
      case 'sad':
        return '😢';
      default:
        return '😐';
    }
  }

  Future<void> _deleteEntry(int hiveIndex) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => Focus(
        skipTraversal: true,
        canRequestFocus: false,
        child: AlertDialog(
          title: const Text('Delete Entry'),
          content: const Text('Are you sure you want to delete this journal entry?'),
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
              child: const Text('Delete'),
            ),
          ],
        ),
=======
      case 'happy': return '😊';
      case 'calm': return '😌';
      case 'grateful': return '🙏';
      case 'anxious': return '😰';
      case 'sad': return '😢';
      default: return '😐';
    }
  }

  Color _getMoodColor(String? mood) {
    switch (mood?.toLowerCase()) {
      case 'happy': return Colors.amber;
      case 'calm': return Colors.blue;
      case 'grateful': return Colors.purple;
      case 'anxious': return Colors.orange;
      case 'sad': return Colors.indigo;
      default: return Colors.grey;
    }
  }

  Future<void> _deleteEntry(int index) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Entry'),
        content: const Text('Are you sure you want to delete this journal entry?'),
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
            child: const Text('Delete'),
          ),
        ],
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      ),
    );

    if (confirmed == true) {
      try {
<<<<<<< HEAD
        await OfflineStorageService.deleteJournalEntry(hiveIndex);
        debugPrint('✅ Journal entry deleted');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('🗑️ Entry deleted'),
              backgroundColor: Colors.orange,
            ),
          );
          _loadEntries();
=======
        // Get the actual entry from sorted list to find its real index in Hive
        final box = await OfflineStorageService.getJournalEntries();
        if (index < box.length) {
          await OfflineStorageService.deleteJournalEntry(index);
          debugPrint('✅ Journal entry deleted');
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('🗑️ Entry deleted'),
                backgroundColor: Colors.orange,
              ),
            );
            _loadEntries();
          }
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        }
      } catch (e) {
        debugPrint('❌ Error deleting journal entry: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete entry: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

<<<<<<< HEAD
  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Focus(
          skipTraversal: true,
          canRequestFocus: false,
          child: AlertDialog(
            title: const Text('Filter Entries'),
            content: SingleChildScrollView(
              child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Mood filter
                const Text('Filter by Mood:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _filterMood == null,
                      onSelected: (selected) {
                        setDialogState(() => _filterMood = null);
                        setState(() {
                          _filterMood = null;
                          _applyFilters();
                        });
                      },
                    ),
                    ..._moods.map((mood) {
                      return ChoiceChip(
                        label: Text('${_getMoodEmoji(mood)} $mood'),
                        selected: _filterMood == mood,
                        onSelected: (selected) {
                          setDialogState(() => _filterMood = selected ? mood : null);
                          setState(() {
                            _filterMood = selected ? mood : null;
                            _applyFilters();
                          });
                        },
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 16),
                
                // Gratitude filter
                CheckboxListTile(
                  title: const Text('🙏 Gratitude entries only'),
                  value: _showGratitudeOnly,
                  onChanged: (value) {
                    setDialogState(() => _showGratitudeOnly = value ?? false);
                    setState(() {
                      _showGratitudeOnly = value ?? false;
                      _applyFilters();
                    });
                  },
                  contentPadding: EdgeInsets.zero,
                ),
                
                const SizedBox(height: 8),
                
                // Date filter
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _filterDate == null
                            ? 'Filter by Date: All'
                            : 'Date: ${_filterDate!.day}/${_filterDate!.month}/${_filterDate!.year}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (_filterDate != null)
                      IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () {
                          setDialogState(() => _filterDate = null);
                          setState(() {
                            _filterDate = null;
                            _applyFilters();
                          });
                        },
                      ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: _filterDate ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime.now(),
                    );
                    if (date != null) {
                      setDialogState(() => _filterDate = date);
                      setState(() {
                        _filterDate = date;
                        _applyFilters();
                      });
                    }
                  },
                  icon: const Icon(Icons.calendar_today, size: 16),
                  label: const Text('Pick Date'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  _filterMood = null;
                  _showGratitudeOnly = false;
                  _filterDate = null;
                  _applyFilters();
                });
                Navigator.pop(context);
              },
              child: const Text('Clear All'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildEntryCard(Map<String, dynamic> entry) {
    final mood = entry['mood'] as String?;
    final content = entry['content'] as String;
    final timestamp = entry['timestamp'] as String;
    final isGratitude = entry['isGratitude'] as bool? ?? false;
    final hiveIndex = entry['hiveIndex'] as int;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isGratitude
            ? BorderSide(color: Colors.amber.shade300, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _addOrEditEntry(existingEntry: entry, hiveIndex: hiveIndex),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isGratitude
                          ? Colors.amber.withValues(alpha: 0.2)
                          : Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _getMoodEmoji(mood),
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            if (isGratitude) ...[
                              const Text('🙏 ', style: TextStyle(fontSize: 14)),
                              const SizedBox(width: 4),
                            ],
                            Text(
                              mood ?? 'No mood',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _formatDate(timestamp),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: Icon(Icons.more_vert, color: Colors.grey[400], size: 20),
                    onSelected: (value) {
                      if (value == 'edit') {
                        _addOrEditEntry(existingEntry: entry, hiveIndex: hiveIndex);
                      } else if (value == 'delete') {
                        _deleteEntry(hiveIndex);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 18),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete, size: 18, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Delete', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                content,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.black87,
                ),
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Map<String, List<Map<String, dynamic>>> _groupByDate(List<Map<String, dynamic>> entries) {
    final Map<String, List<Map<String, dynamic>>> grouped = {};
    
    for (var entry in entries) {
      final date = DateTime.parse(entry['timestamp'] as String);
      final dateKey = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      
      if (!grouped.containsKey(dateKey)) {
        grouped[dateKey] = [];
      }
      grouped[dateKey]!.add(entry);
    }
    
    return grouped;
  }

  String _formatDateHeader(String dateKey) {
    final parts = dateKey.split('-');
    final date = DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
    final now = DateTime.now();
    final difference = now.difference(date).inDays;

    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference < 7) {
      const weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
      return weekdays[date.weekday - 1];
    } else {
      return '${months[date.month - 1]} ${date.day}, ${date.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasActiveFilters = _filterMood != null || _showGratitudeOnly || _filterDate != null || _searchQuery.isNotEmpty;
    final groupedEntries = _groupByDate(_filteredEntries);
    final sortedDateKeys = groupedEntries.keys.toList()..sort((a, b) => b.compareTo(a));

    return Scaffold(
      backgroundColor: Colors.grey[50],
=======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Mind Journal'),
        elevation: 0,
        centerTitle: true,
<<<<<<< HEAD
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.book), text: 'All Entries'),
            Tab(icon: Icon(Icons.favorite), text: 'Gratitude'),
          ],
          onTap: (index) {
            setState(() {
              _showGratitudeOnly = index == 1;
              _applyFilters();
            });
          },
        ),
        actions: [
          IconButton(
            icon: Icon(hasActiveFilters ? Icons.filter_alt : Icons.filter_alt_outlined),
            onPressed: _showFilterDialog,
            tooltip: 'Filter',
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => _addOrEditEntry(),
=======
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: _addEntry,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
            tooltip: 'New Entry',
          ),
        ],
      ),
<<<<<<< HEAD
      body: Column(
        children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search entries...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchQuery = '';
                            _applyFilters();
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                filled: true,
                fillColor: Colors.grey[50],
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                  _applyFilters();
                });
              },
            ),
          ),

          // Active filters display
          if (hasActiveFilters)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (_filterMood != null)
                    Chip(
                      label: Text('${_getMoodEmoji(_filterMood)} $_filterMood'),
                      onDeleted: () {
                        setState(() {
                          _filterMood = null;
                          _applyFilters();
                        });
                      },
                    ),
                  if (_showGratitudeOnly && _tabController.index != 1)
                    Chip(
                      label: const Text('🙏 Gratitude'),
                      onDeleted: () {
                        setState(() {
                          _showGratitudeOnly = false;
                          _applyFilters();
                        });
                      },
                    ),
                  if (_filterDate != null)
                    Chip(
                      label: Text('📅 ${_filterDate!.day}/${_filterDate!.month}/${_filterDate!.year}'),
                      onDeleted: () {
                        setState(() {
                          _filterDate = null;
                          _applyFilters();
                        });
                      },
                    ),
                  if (_searchQuery.isNotEmpty)
                    Chip(
                      label: Text('🔍 "$_searchQuery"'),
                      onDeleted: () {
                        setState(() {
                          _searchQuery = '';
                          _applyFilters();
                        });
                      },
                    ),
                ],
              ),
            ),

          // Entries list
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredEntries.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              hasActiveFilters ? Icons.search_off : Icons.book,
                              size: 96,
                              color: Colors.deepPurple.withValues(alpha: 0.3),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              hasActiveFilters ? 'No matching entries' : 'Your Journal',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              hasActiveFilters
                                  ? 'Try adjusting your filters'
                                  : 'No entries yet. Start journaling!',
                              style: const TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: hasActiveFilters
                                  ? () {
                                      setState(() {
                                        _searchQuery = '';
                                        _filterMood = null;
                                        _showGratitudeOnly = false;
                                        _filterDate = null;
                                        _applyFilters();
                                      });
                                    }
                                  : () => _addOrEditEntry(),
                              icon: Icon(hasActiveFilters ? Icons.clear : Icons.add),
                              label: Text(hasActiveFilters ? 'Clear Filters' : 'Add Entry'),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: sortedDateKeys.length,
                        itemBuilder: (context, sectionIndex) {
                          final dateKey = sortedDateKeys[sectionIndex];
                          final entries = groupedEntries[dateKey]!;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Date header
                              Padding(
                                padding: EdgeInsets.only(left: 4, bottom: 8, top: sectionIndex == 0 ? 0 : 16),
                                child: Text(
                                  _formatDateHeader(dateKey),
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ),
                              // Entries for this date
                              ...entries.map((entry) => _buildEntryCard(entry)),
                            ],
                          );
                        },
                      ),
          ),
        ],
      ),
      floatingActionButton: _filteredEntries.isNotEmpty || hasActiveFilters
          ? FloatingActionButton.extended(
              onPressed: () => _addOrEditEntry(),
              icon: const Icon(Icons.add),
              label: const Text('New Entry'),
=======
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _entries.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.book, size: 96, color: Colors.deepPurple),
                      const SizedBox(height: 16),
                      const Text('Your Journal',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('No entries yet. Start journaling!',
                          style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _addEntry,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Entry'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _entries.length,
                  itemBuilder: (context, index) {
                    final entry = _entries[index];
                    final mood = entry['mood'] as String?;
                    final content = entry['content'] as String;
                    final timestamp = entry['timestamp'] as String;

                    return Dismissible(
                      key: Key('journal_${timestamp}_$index'),
                      background: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(
                          Icons.delete,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      direction: DismissDirection.endToStart,
                      confirmDismiss: (direction) async {
                        return await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Delete Entry'),
                            content: const Text('Are you sure you want to delete this journal entry?'),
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
                                child: const Text('Delete'),
                              ),
                            ],
                          ),
                        );
                      },
                      onDismissed: (direction) async {
                        try {
                          await OfflineStorageService.deleteJournalEntry(index);
                          debugPrint('✅ Journal entry deleted');
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('🗑️ Entry deleted'),
                                backgroundColor: Colors.orange,
                              ),
                            );
                            _loadEntries();
                          }
                        } catch (e) {
                          debugPrint('❌ Error deleting journal entry: $e');
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Failed to delete: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            _loadEntries();
                          }
                        }
                      },
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onLongPress: () => _deleteEntry(index),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        _getMoodEmoji(mood),
                                        style: const TextStyle(fontSize: 24),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            mood ?? 'No mood',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            _formatDate(timestamp),
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.more_vert,
                                      color: Colors.grey[400],
                                      size: 20,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  content,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    height: 1.5,
                                  ),
                                  maxLines: 10,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: _entries.isNotEmpty
          ? FloatingActionButton(
              onPressed: _addEntry,
              child: const Icon(Icons.add),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
            )
          : null,
    );
  }
}
