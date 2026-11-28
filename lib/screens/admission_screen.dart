import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../data/local_portal_store.dart';
import '../data/site_content.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/footer.dart';
import '../widgets/forms.dart';
import '../widgets/nav_bar.dart';
import '../widgets/nav_drawer.dart';

/// Exact clone of admission.html + js/admission.js (UI_ONLY local storage).
class AdmissionScreen extends StatefulWidget {
  const AdmissionScreen({super.key});

  @override
  State<AdmissionScreen> createState() => _AdmissionScreenState();
}

class _AdmissionScreenState extends State<AdmissionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  final _qualCtrl = TextEditingController();
  final _fatherCtrl = TextEditingController();
  final _motherCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _whatsappCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  String _selectedClass = SiteContent.admissionClasses.first;
  String? _photoBase64;
  String _photoFileName = 'No file chosen';
  bool _submitting = false;

  Future<void> _pickDob() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 13, 1, 1),
      firstDate: DateTime(1990),
      lastDate: now,
    );
    if (picked != null) {
      final mm = picked.month.toString().padLeft(2, '0');
      final dd = picked.day.toString().padLeft(2, '0');
      _dobCtrl.text = '${picked.year}-$mm-$dd';
    }
  }

  Future<void> _pickPhoto() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 600,
      imageQuality: 85,
    );
    if (picked == null) return;
    final bytes = await picked.readAsBytes();
    setState(() {
      _photoFileName = picked.name;
      _photoBase64 = 'data:image/jpeg;base64,${base64Encode(bytes)}';
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _submitting) return;
    setState(() => _submitting = true);

    final res = await LocalPortalStore.registerStudent(
      name: _nameCtrl.text,
      dob: _dobCtrl.text,
      course: _selectedClass,
      qualification: _qualCtrl.text,
      fatherName: _fatherCtrl.text,
      motherName: _motherCtrl.text,
      phone: _phoneCtrl.text,
      whatsapp: _whatsappCtrl.text,
      address: _addressCtrl.text,
      email: _emailCtrl.text,
      password: _passwordCtrl.text,
      photoBase64: _photoBase64,
    );

    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(res.message, style: AppTextStyles.base(fontSize: 14)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );

    if (!mounted) return;
    setState(() => _submitting = false);
    context.go(AppRouter.login);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _dobCtrl.dispose();
    _qualCtrl.dispose();
    _fatherCtrl.dispose();
    _motherCtrl.dispose();
    _phoneCtrl.dispose();
    _whatsappCtrl.dispose();
    _addressCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'This field is required' : null;

  @override
  Widget build(BuildContext context) {
    final isMobile = AppSpacing.isTabletOrBelow768(context);

    return Scaffold(
      backgroundColor: AppColors.bgAdmission,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const SiteNavHeader(activePage: NavPageType.admission),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 40,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 700),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 40,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusLg,
                              ),
                              border: Border.all(color: AppColors.slate200),
                              boxShadow: AppSpacing.admissionCardShadow,
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Text(
                                      'ADMISSION 2026-27',
                                      style: AppTextStyles.base(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryGreen,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 30),

                                  // 1. Student Details
                                  const _FormSectionHeader(
                                    title: '1. Student Details',
                                  ),
                                  _twoColOrStack(
                                    isMobile: isMobile,
                                    first: AdmissionFieldBox(
                                      label: 'Full Name *',
                                      child: TextFormField(
                                        controller: _nameCtrl,
                                        validator: _required,
                                        style: AppTextStyles.base(fontSize: 14),
                                        decoration: AdmissionFieldBox.decoration(
                                          hint: "Student's Name",
                                        ),
                                      ),
                                    ),
                                    second: AdmissionFieldBox(
                                      label: 'Date of Birth *',
                                      child: TextFormField(
                                        controller: _dobCtrl,
                                        readOnly: true,
                                        onTap: _pickDob,
                                        validator: _required,
                                        style: AppTextStyles.base(fontSize: 14),
                                        decoration: AdmissionFieldBox.decoration(
                                          hint: 'YYYY-MM-DD',
                                        ),
                                      ),
                                    ),
                                  ),
                                  AdmissionFieldBox(
                                    label: 'Passport Size Photo (Optional)',
                                    child: GestureDetector(
                                      onTap: _pickPhoto,
                                      child: Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 15,
                                          vertical: 12,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.bgColor,
                                          borderRadius: BorderRadius.circular(
                                            AppSpacing.radiusBtn,
                                          ),
                                          border: Border.all(
                                            color: AppColors.slate300,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 10,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.slate200,
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: Text(
                                                'Choose File',
                                                style: AppTextStyles.base(
                                                  fontSize: 12.5,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Text(
                                                _photoFileName,
                                                overflow: TextOverflow.ellipsis,
                                                style: AppTextStyles.base(
                                                  fontSize: 13.5,
                                                  color: AppColors.textMuted,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                  // 2. Academic Details
                                  const _FormSectionHeader(
                                    title: '2. Academic Details',
                                  ),
                                  _twoColOrStack(
                                    isMobile: isMobile,
                                    first: AdmissionFieldBox(
                                      label: 'Select Class *',
                                      child: DropdownButtonFormField<String>(
                                        value: _selectedClass,
                                        decoration:
                                            AdmissionFieldBox.decoration(),
                                        style: AppTextStyles.base(fontSize: 14),
                                        items: SiteContent.admissionClasses
                                            .map(
                                              (c) => DropdownMenuItem(
                                                value: c,
                                                child: Text(c),
                                              ),
                                            )
                                            .toList(),
                                        onChanged: (v) {
                                          if (v != null) {
                                            setState(() => _selectedClass = v);
                                          }
                                        },
                                      ),
                                    ),
                                    second: AdmissionFieldBox(
                                      label: 'Previous Qualification *',
                                      child: TextFormField(
                                        controller: _qualCtrl,
                                        validator: _required,
                                        style: AppTextStyles.base(fontSize: 14),
                                        decoration: AdmissionFieldBox.decoration(
                                          hint: 'E.g., 7th Passed / 10th Passed',
                                        ),
                                      ),
                                    ),
                                  ),

                                  // 3. Family & Contact Details
                                  const _FormSectionHeader(
                                    title: '3. Family & Contact Details',
                                  ),
                                  _twoColOrStack(
                                    isMobile: isMobile,
                                    first: AdmissionFieldBox(
                                      label: "Father's Name *",
                                      child: TextFormField(
                                        controller: _fatherCtrl,
                                        validator: _required,
                                        style: AppTextStyles.base(fontSize: 14),
                                        decoration: AdmissionFieldBox.decoration(
                                          hint: "Father's Name",
                                        ),
                                      ),
                                    ),
                                    second: AdmissionFieldBox(
                                      label: "Mother's Name *",
                                      child: TextFormField(
                                        controller: _motherCtrl,
                                        validator: _required,
                                        style: AppTextStyles.base(fontSize: 14),
                                        decoration: AdmissionFieldBox.decoration(
                                          hint: "Mother's Name",
                                        ),
                                      ),
                                    ),
                                  ),
                                  _twoColOrStack(
                                    isMobile: isMobile,
                                    first: AdmissionFieldBox(
                                      label: 'Phone Number *',
                                      child: TextFormField(
                                        controller: _phoneCtrl,
                                        keyboardType: TextInputType.phone,
                                        validator: _required,
                                        style: AppTextStyles.base(fontSize: 14),
                                        decoration: AdmissionFieldBox.decoration(
                                          hint: 'Mobile Number',
                                        ),
                                      ),
                                    ),
                                    second: AdmissionFieldBox(
                                      label: 'WhatsApp Number',
                                      child: TextFormField(
                                        controller: _whatsappCtrl,
                                        keyboardType: TextInputType.phone,
                                        style: AppTextStyles.base(fontSize: 14),
                                        decoration: AdmissionFieldBox.decoration(
                                          hint: 'WhatsApp Number',
                                        ),
                                      ),
                                    ),
                                  ),
                                  AdmissionFieldBox(
                                    label: 'Residential Address *',
                                    child: TextFormField(
                                      controller: _addressCtrl,
                                      maxLines: 3,
                                      validator: _required,
                                      style: AppTextStyles.base(fontSize: 14),
                                      decoration: AdmissionFieldBox.decoration(
                                        hint: 'Full Address with Pincode',
                                      ),
                                    ),
                                  ),

                                  // 4. Create Portal Account
                                  const _FormSectionHeader(
                                    title: '4. Create Portal Account',
                                  ),
                                  _twoColOrStack(
                                    isMobile: isMobile,
                                    first: AdmissionFieldBox(
                                      label:
                                          'Email Address * (Used for Login & Alerts)',
                                      child: TextFormField(
                                        controller: _emailCtrl,
                                        keyboardType:
                                            TextInputType.emailAddress,
                                        validator: _required,
                                        style: AppTextStyles.base(fontSize: 14),
                                        decoration: AdmissionFieldBox.decoration(
                                          hint: 'example@gmail.com',
                                        ),
                                      ),
                                    ),
                                    second: AdmissionFieldBox(
                                      label:
                                          'Create a Password * (For Portal Login)',
                                      child: TextFormField(
                                        controller: _passwordCtrl,
                                        obscureText: true,
                                        validator: _required,
                                        style: AppTextStyles.base(fontSize: 14),
                                        decoration: AdmissionFieldBox.decoration(
                                          hint: 'Create a strong password',
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 15),
                                  GestureDetector(
                                    onTap: _submit,
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryGreen,
                                        borderRadius: BorderRadius.circular(
                                          AppSpacing.radiusBtn,
                                        ),
                                        boxShadow: AppSpacing.greenButtonShadow,
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        (_submitting
                                                ? 'Registering & Sending Email...'
                                                : 'Complete Registration')
                                            .toUpperCase(),
                                        style: AppTextStyles.base(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SiteFooter(variant: FooterVariant.admission),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _twoColOrStack({
    required bool isMobile,
    required Widget first,
    required Widget second,
  }) {
    if (isMobile) {
      return Column(children: [first, second]);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: first),
        const SizedBox(width: 20),
        Expanded(child: second),
      ],
    );
  }
}

class _FormSectionHeader extends StatelessWidget {
  final String title;

  const _FormSectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 10, bottom: 20),
      padding: const EdgeInsets.only(bottom: 8),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.slate200, width: 2),
        ),
      ),
      child: Text(
        title,
        style: AppTextStyles.base(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.primaryGreen,
        ),
      ),
    );
  }
}
