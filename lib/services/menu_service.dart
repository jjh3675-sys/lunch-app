import 'dart:math';
import '../models/menu_item.dart';

class MenuService {
  static final MenuService _instance = MenuService._internal();
  factory MenuService() => _instance;
  MenuService._internal();

  final List<MenuItem> _menuItems = [
    MenuItem(
      name: '김치찌개',
      category: '한식',
      description: '얼큰하고 시원한 김치찌개',
      imageUrl: 'assets/images/kimchi_stew.jpg',
      price: 8000,
      tags: ['얼큰한', '시원한', '한식'],
    ),
    MenuItem(
      name: '된장찌개',
      category: '한식',
      description: '구수하고 진한 된장찌개',
      imageUrl: 'assets/images/doenjang_stew.jpg',
      price: 7000,
      tags: ['구수한', '진한', '한식'],
    ),
    MenuItem(
      name: '불고기',
      category: '한식',
      description: '달콤짭짤한 불고기',
      imageUrl: 'assets/images/bulgogi.jpg',
      price: 12000,
      tags: ['달콤한', '짭짤한', '한식'],
    ),
    MenuItem(
      name: '비빔밥',
      category: '한식',
      description: '다양한 나물이 들어간 비빔밥',
      imageUrl: 'assets/images/bibimbap.jpg',
      price: 9000,
      tags: ['건강한', '다양한', '한식'],
    ),
    MenuItem(
      name: '라면',
      category: '일식',
      description: '얼큰한 돈코츠 라면',
      imageUrl: 'assets/images/ramen.jpg',
      price: 10000,
      tags: ['얼큰한', '따뜻한', '일식'],
    ),
    MenuItem(
      name: '초밥',
      category: '일식',
      description: '신선한 생선 초밥',
      imageUrl: 'assets/images/sushi.jpg',
      price: 15000,
      tags: ['신선한', '고급스러운', '일식'],
    ),
    MenuItem(
      name: '우동',
      category: '일식',
      description: '쫄깃한 면발의 우동',
      imageUrl: 'assets/images/udon.jpg',
      price: 8000,
      tags: ['쫄깃한', '따뜻한', '일식'],
    ),
    MenuItem(
      name: '짜장면',
      category: '중식',
      description: '진한 춘장 소스의 짜장면',
      imageUrl: 'assets/images/jjajangmyeon.jpg',
      price: 6000,
      tags: ['진한', '달콤한', '중식'],
    ),
    MenuItem(
      name: '짬뽕',
      category: '중식',
      description: '얼큰하고 시원한 짬뽕',
      imageUrl: 'assets/images/jjamppong.jpg',
      price: 7000,
      tags: ['얼큰한', '시원한', '중식'],
    ),
    MenuItem(
      name: '탕수육',
      category: '중식',
      description: '바삭하고 달콤한 탕수육',
      imageUrl: 'assets/images/tangsuyuk.jpg',
      price: 18000,
      tags: ['바삭한', '달콤한', '중식'],
    ),
    MenuItem(
      name: '파스타',
      category: '양식',
      description: '크림 소스의 파스타',
      imageUrl: 'assets/images/pasta.jpg',
      price: 12000,
      tags: ['부드러운', '크림', '양식'],
    ),
    MenuItem(
      name: '스테이크',
      category: '양식',
      description: '육즙 가득한 스테이크',
      imageUrl: 'assets/images/steak.jpg',
      price: 25000,
      tags: ['육즙', '고급스러운', '양식'],
    ),
    MenuItem(
      name: '피자',
      category: '양식',
      description: '치즈 가득한 피자',
      imageUrl: 'assets/images/pizza.jpg',
      price: 20000,
      tags: ['치즈', '바삭한', '양식'],
    ),
    MenuItem(
      name: '샐러드',
      category: '양식',
      description: '신선한 채소 샐러드',
      imageUrl: 'assets/images/salad.jpg',
      price: 8000,
      tags: ['신선한', '건강한', '양식'],
    ),
    MenuItem(
      name: '샌드위치',
      category: '양식',
      description: '다양한 재료의 샌드위치',
      imageUrl: 'assets/images/sandwich.jpg',
      price: 6000,
      tags: ['간편한', '다양한', '양식'],
    ),
  ];

  List<MenuItem> getAllMenus() {
    return List.from(_menuItems);
  }

  List<MenuItem> getMenusByCategory(String category) {
    return _menuItems.where((menu) => menu.category == category).toList();
  }

  List<String> getAllCategories() {
    return _menuItems.map((menu) => menu.category).toSet().toList();
  }

  MenuItem getRandomMenu() {
    final random = Random();
    return _menuItems[random.nextInt(_menuItems.length)];
  }

  MenuItem getRandomMenuByCategory(String category) {
    final categoryMenus = getMenusByCategory(category);
    if (categoryMenus.isEmpty) return getRandomMenu();
    
    final random = Random();
    return categoryMenus[random.nextInt(categoryMenus.length)];
  }

  List<MenuItem> getRecommendedMenus({int count = 3}) {
    final random = Random();
    final shuffledMenus = List<MenuItem>.from(_menuItems);
    shuffledMenus.shuffle(random);
    
    return shuffledMenus.take(count).toList();
  }

  List<MenuItem> searchMenus(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _menuItems.where((menu) {
      return menu.name.toLowerCase().contains(lowercaseQuery) ||
             menu.description.toLowerCase().contains(lowercaseQuery) ||
             menu.tags.any((tag) => tag.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }
}
