import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/screens/education_list_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

class EducationFormPage extends StatefulWidget {
  const EducationFormPage({super.key});

  @override
  State<EducationFormPage> createState() => _EducationFormPageState();
}

class _EducationFormPageState extends State<EducationFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _startYearController = TextEditingController();
  final _endYearController = TextEditingController();

  String _institution = "";
  String? _level; 
  String _description = "";
  bool _isOngoing = false;
  String _skills = "";
  String _imageUrl = "";
  bool _isSubmitting = false;

  final List<String> _levels = const [
    'Elementary School',
    'Junior High School',
    'Senior High School',
    "Bachelor's Degree",
  ];

  @override
  void dispose() {
    _startYearController.dispose();
    _endYearController.dispose();
    super.dispose();
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 6),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  String? _validateYear(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName tidak boleh kosong!";
    }
    final year = int.tryParse(value.trim());
    if (year == null || value.trim().length != 4) {
      return "$fieldName harus 4 digit angka!";
    }
    if (year < 1900 || year > 2100) {
      return "$fieldName harus antara 1900 dan 2100!";
    }
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final loggedIn = await ensureLoggedIn(context);
    if (!loggedIn || !mounted) return;

    final auth = context.read<AuthState>();
    final api = context.read<ApiClient>();
    final token = auth.token!;

    setState(() {
      _isSubmitting = true;
    });

    try {
      final skillList = _skills
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .join(', ');

      final newEducation = Education(
        title: _institution.trim(),
        description: _description.trim(),
        categoryEdu: _level!,
        startYear: int.parse(_startYearController.text.trim()),
        endYear: _isOngoing ? null : int.parse(_endYearController.text.trim()),
        isOngoing: _isOngoing,
        skills: skillList,
        thumbnail: _imageUrl.trim().isEmpty ? null : _imageUrl.trim(),
      );

      await api.createEducation(newEducation, token: token);
      if (!mounted) return;

      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Education berhasil ditambahkan!'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Institusi: ${newEducation.title}'),
                Text('Jenjang: ${newEducation.categoryEdu}'),
                Text('Deskripsi: ${newEducation.description}'),
                Text(
                  'Masih Berlangsung: ${newEducation.isOngoing ? "Ya" : "Tidak"}',
                ),
                Text('Tahun Mulai: ${newEducation.startYear}'),
                Text(
                  'Tahun Selesai: ${newEducation.isOngoing ? "Sekarang" : newEducation.endYear}',
                ),
                Text('Skill: ${skillList.isEmpty ? "-" : skillList}'),
                Text('URL Gambar: ${newEducation.thumbnail ?? "-"}'),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const EducationListScreen()),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      final tokenRejected =
          e.statusCode == 401 ||
          (e.statusCode == 403 && e.message.contains('Invalid token'));

      if (tokenRejected) {
        await auth.logout();
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sesi habis. Silakan login lagi.')),
        );
        await ensureLoggedIn(context); 
        return;
      }

      String message;
      if (e.statusCode == 403) {
        message = 'Akun ini tidak diizinkan menambah education.';
      } else if (e.statusCode == 400) {
        message = 'Data tidak valid: ${e.message}';
      } else {
        message = 'Gagal menyimpan (${e.statusCode}).';
      }
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak bisa terhubung ke server.')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Tambah Education Baru')),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _label("Nama Institusi/Jenjang"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextFormField(
                  maxLength: 100,
                  decoration: _decoration("Masukkan jenjang pendidikanmu"),
                  onChanged: (String? value) => _institution = value ?? "",
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Nama institusi tidak boleh kosong!";
                    }
                    if (value.trim().length > 100) {
                      return "Nama institusi maksimal 100 karakter!";
                    }
                    return null;
                  },
                ),
              ),

              _label("Jenjang Pendidikan"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: DropdownButtonFormField<String>(
                  decoration: _decoration("---------"),
                  initialValue: _level,
                  items: _levels
                      .map(
                        (level) =>
                            DropdownMenuItem(value: level, child: Text(level)),
                      )
                      .toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _level = newValue;
                    });
                  },
                  validator: (String? value) {
                    if (value == null || value.isEmpty) {
                      return "Pilih jenjang pendidikan!";
                    }
                    return null;
                  },
                ),
              ),

              _label("Deskripsi"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextFormField(
                  maxLines: 5,
                  decoration: _decoration("Ceritakan pengalaman pendidikanmu"),
                  onChanged: (String? value) => _description = value ?? "",
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Deskripsi tidak boleh kosong!";
                    }
                    return null;
                  },
                ),
              ),

              _label("Masih Berlangsung?"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text("Ya, pendidikan ini masih berlangsung"),
                  value: _isOngoing,
                  onChanged: (bool? value) {
                    setState(() {
                      _isOngoing = value ?? false;
                      if (_isOngoing) {
                        _endYearController.clear();
                      }
                    });
                  },
                ),
              ),

              _label("Tahun Mulai"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextFormField(
                  controller: _startYearController,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  decoration: _decoration("Masukkan tahun mulai pendidikan"),
                  validator: (String? value) =>
                      _validateYear(value, "Tahun mulai"),
                ),
              ),

              _label("Tahun Selesai"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextFormField(
                  controller: _endYearController,
                  enabled: !_isOngoing,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  decoration: _decoration(
                    _isOngoing
                        ? "Tidak perlu diisi (masih berlangsung)"
                        : "Masukkan tahun selesai pendidikan",
                  ),
                  validator: (String? value) {
                    if (_isOngoing) return null;
                    final error = _validateYear(value, "Tahun selesai");
                    if (error != null) return error;
                    final start = int.tryParse(
                      _startYearController.text.trim(),
                    );
                    final end = int.parse(value!.trim());
                    if (start != null && end < start) {
                      return "Tahun selesai tidak boleh sebelum tahun mulai!";
                    }
                    return null;
                  },
                ),
              ),

              _label("Skill (pisahkan dengan koma)"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextFormField(
                  decoration: _decoration("Masukkan skills yang kamu dapatkan"),
                  onChanged: (String? value) => _skills = value ?? "",
                ),
              ),

              _label("URL Gambar"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: TextFormField(
                  keyboardType: TextInputType.url,
                  decoration: _decoration(
                    "https://drive.google.com/thumbnail?id=...&sz=w1000",
                  ),
                  onChanged: (String? value) => _imageUrl = value ?? "",
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return null; // opsional
                    }
                    final text = value.trim();
                    if (text.length > 200) {
                      return "URL terlalu panjang (maksimal 200 karakter).";
                    }
                    final uri = Uri.tryParse(text);
                    final isDriveThumbnail =
                        uri != null &&
                        uri.scheme == 'https' &&
                        uri.host == 'drive.google.com' &&
                        uri.path == '/thumbnail' &&
                        (uri.queryParameters['id'] ?? '').isNotEmpty;
                    if (!isDriveThumbnail) {
                      return "Gunakan format: https://drive.google.com/thumbnail?id=FILE_ID&sz=w1000";
                    }
                    return null;
                  },
                ),
              ),

              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    onPressed: _isSubmitting ? null : _submit,
                    child: _isSubmitting
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text(
                            "Tambah Education",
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
