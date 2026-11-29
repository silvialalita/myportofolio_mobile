
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';

class ExperienceFormPage extends StatefulWidget {
  const ExperienceFormPage({super.key});

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();

  String _experienceTitle = "";
  String _description = "";
  String _category = "committee";
  String _thumbnail = "";
  DateTime? _endedAt;

  // Value kategori mengikuti format yang dikirim ke Django API.
  final List<Map<String, String>> _categories = [
    {'value': 'internship', 'label': 'Internship'},
    {'value': 'research', 'label': 'Research'},
    {'value': 'volunteer', 'label': 'Volunteer'},
    {'value': 'part-time', 'label': 'Part-Time'},
    {'value': 'full-time', 'label': 'Full-Time'},
    {'value': 'freelance', 'label': 'Freelance'},
    {'value': 'committee', 'label': 'Committee'},
  ];

  // Thumbnail opsional, tetapi format URL harus valid jika diisi.
  String? _validateUrl(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    final uri = Uri.tryParse(value.trim());

    if (uri == null ||
        !uri.hasScheme ||
        !uri.hasAuthority ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      return "Masukkan URL yang valid!";
    }

    return null;
  }

  // Memformat tanggal agar mudah dibaca.
  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  // Memilih tanggal selesai pengalaman.
  Future<void> _selectEndDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _endedAt ?? DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );

    if (selectedDate != null) {
      setState(() {
        _endedAt = selectedDate;
      });
    }
  }

  // Mengirim Experience ke backend.
  Future<void> _submit() async {
    // 1. Validasi form.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // 2. Pastikan pengguna sudah login.
    final loggedIn = await ensureLoggedIn(context);

    if (!loggedIn || !mounted) {
      return;
    }

    final authState = context.read<AuthState>();
    final token = authState.token;

    if (token == null) {
      return;
    }

    // 3. Membuat objek Experience sesuai model API.
    final newExperience = Experience(
      title: _experienceTitle.trim(),
      description: _description.trim(),
      category: _category,
      thumbnail: _thumbnail.trim(),
      endedAt: _endedAt,
    );

    try {
      // 4. Mengirim Experience ke backend.
      final createdExperience =
          await context.read<ApiClient>().createExperience(
                newExperience,
                token: token,
              );

      if (!mounted) return;

      // 5. Menampilkan konfirmasi jika berhasil.
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: Theme.of(context).colorScheme.primary,
            title: const Text(
              'Pengalaman berhasil ditambahkan!',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Title: ${createdExperience.title}'),
                  Text('Description: ${createdExperience.description}'),
                  Text('Category: ${createdExperience.categoryDisplay.isEmpty ? createdExperience.category : createdExperience.categoryDisplay}'),
                  Text(
                    'Thumbnail: ${createdExperience.thumbnail.isEmpty ? '-' : createdExperience.thumbnail}',
                  ),
                  Text(
                    'Started At: ${createdExperience.startedAt == null ? '-' : _formatDate(createdExperience.startedAt!)}',
                  ),
                  Text(
                    'Ended At: ${createdExperience.endedAt == null ? '-' : _formatDate(createdExperience.endedAt!)}',
                  ),
                  Text(
                    'Status: ${createdExperience.isOngoing ? 'On Going' : 'Completed'}',
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                child: const Text(
                  'OK',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  _formKey.currentState!.reset();

                  setState(() {
                    _experienceTitle = "";
                    _description = "";
                    _category = "committee";
                    _thumbnail = "";
                    _endedAt = null;
                  });
                },
              ),
            ],
          );
        },
      );
    } on ApiException catch (e) {
      if (!mounted) return;

      // 6. Jika token tidak valid (401).
      if (e.statusCode == 401) {
        await authState.logout();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Sesi login berakhir. Silakan login kembali.',
            ),
          ),
        );

        await ensureLoggedIn(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Gagal menambahkan pengalaman: ${e.message}',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Terjadi kesalahan: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text('Add Experience Form'),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === Title ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Nama Pengalaman",
                    labelText: "Title",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    _experienceTitle = value ?? "";
                  },
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Nama pengalaman tidak boleh kosong!";
                    }
                    return null;
                  },
                ),
              ),

              // === Description ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: "Deskripsi Pengalaman",
                    labelText: "Description",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    _description = value ?? "";
                  },
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Deskripsi pengalaman tidak boleh kosong!";
                    }
                    return null;
                  },
                ),
              ),

              // === Category ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Category",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  initialValue: _category,
                  items: _categories.map((category) {
                    return DropdownMenuItem<String>(
                      value: category['value'],
                      child: Text(category['label']!),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    _category = newValue ?? "committee";
                  },
                ),
              ),

              // === Thumbnail URL (Optional) ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "URL Pengalaman (opsional)",
                    labelText: "Thumbnail URL (Optional)",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    _thumbnail = value ?? "";
                  },
                  validator: _validateUrl,
                ),
              ),

              // === End Date (Optional) ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _selectEndDate,
                        child: Text(
                          _endedAt == null
                              ? "End Date (Optional)"
                              : "End Date: ${_formatDate(_endedAt!)}",
                        ),
                      ),
                    ),
                    if (_endedAt != null)
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _endedAt = null;
                          });
                        },
                        icon: const Icon(Icons.clear),
                        tooltip: 'Hapus tanggal selesai',
                      ),
                  ],
                ),
              ),

              // === Tombol Simpan ===
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    onPressed: _submit,
                    child: const Text(
                      "Save",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
