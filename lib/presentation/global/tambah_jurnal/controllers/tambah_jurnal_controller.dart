import 'package:get/get.dart';
import 'package:pkl_hummatech/data/models/jurnal/jurnalmodel.dart';

class FormJurnalController extends GetxController {
  var judul = ''.obs;
  var deskripsi = ''.obs;
  var filePath = RxnString(); // Nullable string for file path
  var isEditMode = false.obs;
  JournalModel? journalData;

  @override
  void onInit() {
    super.onInit();
    // Check if we received journal data for editing
    final arguments = Get.arguments;
    if (arguments != null && arguments is JournalModel) {
      journalData = arguments;
      isEditMode.value = true;
      // Initialize fields with existing data
      judul.value = journalData!.title;
      deskripsi.value = journalData!.description;
      filePath.value = journalData!.filePath;
    } else {
      // For new entries, set default values
      deskripsi.value = 'Masukan Judul Disini';
    }
  }

  void updateJudul(String newJudul) {
    judul.value = newJudul;
  }

  void updateDeskripsi(String newDeskripsi) {
    deskripsi.value = newDeskripsi;
  }

  void updateFilePath(String? path) {
    filePath.value = path;
  }

  // Save method
  void saveJurnal() {
    JournalModel journal = JournalModel(
      id: isEditMode.value ? journalData?.id : null,
      title: judul.value,
      description: deskripsi.value,
      date: DateTime.now().toString(), // You might want to format this properly
      status: 'Mengisi Jurnal', // You might want to make this dynamic
      filePath: filePath.value,
    );

    // TODO: Implement the actual save logic to your service
    print("Jurnal ${isEditMode.value ? 'updated' : 'saved'} - Title: ${journal.title}, Description: ${journal.description}, File: ${journal.filePath}");

    // Navigate back after saving
    Get.back();
  }
}