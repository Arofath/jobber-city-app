import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CvController extends GetxController {
  var selectedFile = Rxn<PlatformFile>();
  var isScanning = false.obs; // for showing loading indicator
  var savedCvName = "".obs;
  var savedCvPath = "".obs;

  final String _apiKey = "AIzaSyAfS5uohqbZkn4UFIsDY6xnQseCqOMKm_Y";
  var extractedCvData = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    // ពេលបើក App (ឬហៅ Controller) ត្រូវទាញយក CV ដែលធ្លាប់ Save មកបង្ហាញ
    _loadSavedCv();
  }

  Future<void> scanCvWithGemini(PlatformFile file) async {
    isScanning.value = true;
    try {
      // ១. រៀបចំ Model (ប្រើ 2.5-flash ព្រោះវាលឿន និងស្គាល់ PDF)
      final model = GenerativeModel(
        model: "gemini-2.5-flash",
        apiKey: _apiKey,
        // បញ្ជាឱ្យ AI ឆ្លើយតបជា JSON ជានិច្ច
        generationConfig: GenerationConfig(
          responseMimeType: "application/json",
        ),
      );

      // ២. អានឯកសារ PDF ទៅជា Bytes ដើម្បីបញ្ជូនទៅ Gemini
      final fileBytes = await File(file.path!).readAsBytes();
      final pdfPart = DataPart('application/pdf', fileBytes);

      // ៣. សរសេរ Prompt ធ្វើជា Gatekeeper
      final prompt = TextPart('''
        You are an expert HR ATS (Applicant Tracking System). I will provide you with a PDF document.
        
        Task 1: Determine if this document is a valid CV or Resume.
        Task 2: If it IS a CV, extract the applicant's core information.
        
        Return ONLY a JSON object strictly matching this schema:
        {
          "is_valid_cv": boolean,
          "reason": "String explaining why it is or isn't a CV",
          "extracted_data": {
             "first_name": "String or null",
             "last_name": "String or null",
             "email": "String or null",
             "phone": "String or null",
             "summary": "String or null",
             "skills": ["Skill 1", "Skill 2"],
             "experience": [
                {
                  "company": "String", 
                  "position": "String", 
                  "duration": "String (e.g., Jan 2020 - Present)", 
                  "description": "String"
                }
             ],
             "education": [
                {
                  "institution": "String", 
                  "degree": "String", 
                  "year": "String"
                }
             ]
          }
        }
      ''');

      // ៤. បញ្ជូនសំណើទៅកាន់ Gemini
      final response = await model.generateContent([
        Content.multi([prompt, pdfPart]),
      ]);

      if (selectedFile.value == null) {
        debugPrint(
          "User បានលុប File ចោលមុនពេល AI ស្កេនចប់។ បញ្ឈប់ប្រតិបត្តិការ!",
        );
        return; // បញ្ឈប់ការងារត្រឹមនេះ ដោយស្ងាត់ៗ មិនបាច់បង្ហាញអ្វីទាំងអស់
      }

      // ៥. ចាប់យកលទ្ធផល JSON
      if (response.text != null) {
        final Map<String, dynamic> data = jsonDecode(response.text!);

        // ឆែកមើលលក្ខខណ្ឌការពារ PDF ក្លែងក្លាយ
        if (data['is_valid_cv'] == false) {
          selectedFile.value = null; // លុប File ចោលវិញ
          Get.snackbar(
            "Failed Scanning",
            "It is not a valid CV.",
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
            duration: const Duration(seconds: 5),
          );
        } else {
          // ជោគជ័យ! ជា CV ពិតប្រាកដ
          extractedCvData.value = data['extracted_data'];
          Get.snackbar(
            "Scanning Successful",
            "Your CV has been scanned successfully!",
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      if (selectedFile.value != null) {
        Get.snackbar(
          "Error",
          "An error occurred while scanning the CV: $e",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } finally {
      isScanning.value = false;
    }
  }

  // កន្លែងរើស File ដែលអ្នកមានស្រាប់
  Future<void> pickCv() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'pdf',
      ], // ដាក់តែ PDF សិនព្រោះ Gemini Support ខ្លាំងលើនេះ
    );

    if (result != null) {
      selectedFile.value = result.files.single;
      // ពេលរើស File រួច បញ្ជូនទៅ AI ស្កេនភ្លាមៗ
      await scanCvWithGemini(selectedFile.value!);
    }
  }

  Future<void> saveCv() async {
    // ត្រូវប្រាកដថាមាន File ដែលបានរើស
    if (selectedFile.value != null) {
      try {
        // ក. បើក SharedPreferences
        final prefs = await SharedPreferences.getInstance();

        // ខ. ចាប់យកឈ្មោះ និង ទីតាំង File
        String fileName = selectedFile.value!.name;
        String filePath = selectedFile.value!.path ?? '';

        // គ. រក្សាទុកវាចូលទៅក្នុង Local Storage របស់ទូរស័ព្ទ
        await prefs.setString('cv_name', fileName);
        await prefs.setString('cv_path', filePath);

        // ឃ. Update អថេរ (Observables) ដើម្បីឱ្យ UI ដឹងថាមាន File ផ្លូវការហើយ
        savedCvName.value = fileName;
        savedCvPath.value = filePath;

        // ង. សម្អាត selectedFile ចោល ដើម្បីឱ្យ UI ប្តូរទៅជារូបរាង "Saved File"
        selectedFile.value = null;

        // ច. បង្ហាញសារជោគជ័យ
        Get.snackbar(
          "Success",
          "Your CV has been saved successfully!",
          backgroundColor: Colors.blue, // ប្រើពណ៌ខៀវតាម Design របស់អ្នក
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
        );
      } catch (e) {
        Get.snackbar(
          "Error",
          "There was an error saving your CV: $e",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    }
  }

  Future<void> _loadSavedCv() async {
    final prefs = await SharedPreferences.getInstance();
    savedCvName.value = prefs.getString('cv_name') ?? '';
    savedCvPath.value = prefs.getString('cv_path') ?? '';
  }

  void removeSelectedFile() {
    selectedFile.value = null;
    isScanning.value = false;
  }

  // លុប CV ផ្លូវការដែលបាន Save រួចចេញពីប្រព័ន្ធ
  Future<void> deleteSavedCv() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cv_name');
    await prefs.remove('cv_path');
    savedCvName.value = '';
    savedCvPath.value = '';

    Get.snackbar(
      "Deleted",
      "Your saved CV has been deleted.",
      backgroundColor: Colors.orange,
      colorText: Colors.white,
    );
  }
}
