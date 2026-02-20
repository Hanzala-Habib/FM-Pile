import 'package:get/get.dart';
import '../../../../app/data/services/mock_data_service.dart';
import '../../../../app/routes/app_routes.dart';

class ChatListController extends GetxController {
  final mockService = Get.find<MockDataService>();

  // Observable list of chats sorted by most recent
  final chats = <MockChat>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Bind to mock service chats
    chats.bindStream(mockService.chats.stream);
    // Initial sort
    sortChats();
    // Listen for changes
    ever(mockService.chats, (_) => sortChats());
  }

  void sortChats() {
    var sorted = List<MockChat>.from(mockService.chats);
    sorted.sort((a, b) {
      final aTime = a.lastMessage.timestamp;
      final bTime = b.lastMessage.timestamp;
      return bTime.compareTo(aTime); // Descending order
    });
    chats.assignAll(sorted);
  }

  void openChat(String chatId) {
    Get.toNamed(Routes.CHAT_DETAIL, arguments: chatId);
  }
}
