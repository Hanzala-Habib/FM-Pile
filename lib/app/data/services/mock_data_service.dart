import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// A simple Product model for mock data
class MockProduct {
  final String id;
  final String name;
  final String description;
  final double price;
  final int stock;
  final String image;
  final String category;
  final bool isActive;
  final List<String> tags;
  final int quantity;
  final double aiQualityScore;
  final bool isDraft;
  final bool isPaused;
  final bool isHidden;
  final int viewsCount;
  final int messagesCount;

  MockProduct({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.image,
    required this.category,
    this.isActive = true,
    this.tags = const [],
    this.quantity = 1,
    this.aiQualityScore = 85.0,
    this.isDraft = false,
    this.isPaused = false,
    this.isHidden = false,
    this.viewsCount = 0,
    this.messagesCount = 0,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'price': price,
    'stock': stock,
    'image': image,
    'category': category,
    'isActive': isActive,
    'tags': tags,
    'quantity': quantity,
    'aiQualityScore': aiQualityScore,
    'isDraft': isDraft,
    'isPaused': isPaused,
    'isHidden': isHidden,
    'viewsCount': viewsCount,
    'messagesCount': messagesCount,
  };

  factory MockProduct.fromJson(Map<String, dynamic> json) => MockProduct(
    id: json['id'],
    name: json['name'],
    description: json['description'],
    price: json['price'],
    stock: json['stock'],
    image: json['image'],
    category: json['category'],
    isActive: json['isActive'],
    tags: List<String>.from(json['tags'] ?? []),
    quantity: json['quantity'] ?? 1,
    aiQualityScore: (json['aiQualityScore'] ?? 85.0).toDouble(),
    isDraft: json['isDraft'] ?? false,
    isPaused: json['isPaused'] ?? false,
    isHidden: json['isHidden'] ?? false,
    viewsCount: json['viewsCount'] ?? 0,
    messagesCount: json['messagesCount'] ?? 0,
  );
}

class MockUser {
  final String id;
  final String name;
  final String email;
  final String role; // 'buyer', 'seller'
  final bool hasStore;
  final bool hasPaymentAddon;

  MockUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.hasStore = false,
    this.hasPaymentAddon = false,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'role': role,
    'hasStore': hasStore,
    'hasPaymentAddon': hasPaymentAddon,
  };

  factory MockUser.fromJson(Map<String, dynamic> json) => MockUser(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    role: json['role'],
    hasStore: json['hasStore'] ?? false,
    hasPaymentAddon: json['hasPaymentAddon'] ?? false,
  );
}

class MockMessage {
  final String id;
  final String senderId;
  final String text;
  final DateTime timestamp;
  final bool isRead;

  MockMessage({
    required this.id,
    required this.senderId,
    required this.text,
    required this.timestamp,
    this.isRead = false,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'senderId': senderId,
    'text': text,
    'timestamp': timestamp.toIso8601String(),
    'isRead': isRead,
  };

  factory MockMessage.fromJson(Map<String, dynamic> json) => MockMessage(
    id: json['id'],
    senderId: json['senderId'],
    text: json['text'],
    timestamp: DateTime.parse(json['timestamp']),
    isRead: json['isRead'] ?? false,
  );
}

class MockChat {
  final String id;
  final String otherUserId;
  final String otherUserName;
  final String otherUserImage;
  final List<MockMessage> messages;

  MockChat({
    required this.id,
    required this.otherUserId,
    required this.otherUserName,
    required this.otherUserImage,
    required this.messages,
  });

  MockMessage get lastMessage => messages.isNotEmpty
      ? messages.last
      : MockMessage(id: '', senderId: '', text: '', timestamp: DateTime.now());
  int get unreadCount =>
      messages.where((m) => !m.isRead && m.senderId == otherUserId).length;

  Map<String, dynamic> toJson() => {
    'id': id,
    'otherUserId': otherUserId,
    'otherUserName': otherUserName,
    'otherUserImage': otherUserImage,
    'messages': messages.map((m) => m.toJson()).toList(),
  };

  factory MockChat.fromJson(Map<String, dynamic> json) => MockChat(
    id: json['id'],
    otherUserId: json['otherUserId'],
    otherUserName: json['otherUserName'],
    otherUserImage: json['otherUserImage'],
    messages: (json['messages'] as List)
        .map((m) => MockMessage.fromJson(m))
        .toList(),
  );
}

class MockDataService extends GetxService {
  final _box = GetStorage();

  final currentUser = Rxn<MockUser>();
  final products = <MockProduct>[].obs;
  final chats = <MockChat>[].obs;
  final isSellerMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  void _loadData() {
    // Load User
    final userJson = _box.read('current_user');
    if (userJson != null) {
      currentUser.value = MockUser.fromJson(userJson);
    }

    // Load Products
    final productsJson = _box.read('products');
    if (productsJson != null) {
      products.assignAll(
        (productsJson as List).map((e) => MockProduct.fromJson(e)).toList(),
      );
    } else {
      // Initialize with dummy data if empty

      products.assignAll([
        MockProduct(
          id: '1',
          name: 'Vintage Denim Jacket',
          description: 'Classic 90s denim jacket in great condition.',
          price: 45.0,
          stock: 1,
          image:
              'assets/images/product_placeholder_1.jpg', // Ensure these assets exist or use placeholders
          category: 'Clothing',
        ),
        MockProduct(
          id: '2',
          name: 'Leather Boots',
          description: 'Brown leather boots, size 10.',
          price: 80.0,
          stock: 5,
          image: '',
          category: 'Footwear',
        ),
      ]);
      _saveProducts();
    }

    // Load Chats
    final chatsJson = _box.read('chats');
    if (chatsJson != null) {
      chats.assignAll(
        (chatsJson as List).map((e) => MockChat.fromJson(e)).toList(),
      );
    } else {
      // Dummy Chats
      chats.assignAll([
        MockChat(
          id: '1',
          otherUserId: 'user_2',
          otherUserName: 'Alice Smith',
          otherUserImage: '',
          messages: [
            MockMessage(
              id: 'm1',
              senderId: 'user_2',
              text: 'Hi, is this item still available?',
              timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
              isRead: false,
            ),
          ],
        ),
        MockChat(
          id: '2',
          otherUserId: 'user_3',
          otherUserName: 'Bob Jones',
          otherUserImage: '',
          messages: [
            MockMessage(
              id: 'm2',
              senderId: 'user_123', // Me
              text: 'Yes, I can ship it tomorrow.',
              timestamp: DateTime.now().subtract(const Duration(hours: 1)),
              isRead: true,
            ),
            MockMessage(
              id: 'm3',
              senderId: 'user_3',
              text: 'Great, thanks!',
              timestamp: DateTime.now().subtract(
                const Duration(hours: 1, minutes: 2),
              ),
              isRead: true,
            ),
          ],
        ),
      ]);
      _saveChats();
    }

    // Load Mode
    isSellerMode.value = _box.read('is_seller_mode') ?? false;
  }

  void _saveChats() {
    _box.write('chats', chats.map((e) => e.toJson()).toList());
  }

  void _saveUser() {
    if (currentUser.value != null) {
      _box.write('current_user', currentUser.value!.toJson());
    } else {
      _box.remove('current_user');
    }
  }

  void _saveProducts() {
    _box.write('products', products.map((e) => e.toJson()).toList());
  }

  void _saveMode() {
    _box.write('is_seller_mode', isSellerMode.value);
  }

  // --- Auth Methods ---

  Future<bool> login(String email, String password) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock login success for any email/password for now
    currentUser.value = MockUser(
      id: 'user_123',
      name: 'John Doe',
      email: email,
      role: 'buyer',
    );
    _saveUser();
    return true;
  }

  void logout() {
    currentUser.value = null;
    isSellerMode.value = false;
    _box.remove('current_user');
    _box.remove('is_seller_mode');
    Get.offAllNamed('/login'); // Assuming '/login' is the route
  }

  void toggleRole() {
    isSellerMode.value = !isSellerMode.value;
    _saveMode();
  }

  // --- Product Methods ---

  void addProduct(MockProduct product) {
    products.add(product);
    _saveProducts();
  }

  void updateProduct(MockProduct product) {
    final index = products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      products[index] = product;
      _saveProducts();
    }
  }

  void deleteProduct(String id) {
    products.removeWhere((p) => p.id == id);
    _saveProducts();
  }

  void toggleProductStatus(String id) {
    final index = products.indexWhere((p) => p.id == id);
    if (index != -1) {
      final p = products[index];
      products[index] = MockProduct(
        id: p.id,
        name: p.name,
        description: p.description,
        price: p.price,
        stock: p.stock,
        image: p.image,
        category: p.category,
        isActive: !p.isActive,
      );
      _saveProducts();
    }
  }
}
