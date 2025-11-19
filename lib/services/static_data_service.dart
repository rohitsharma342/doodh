import '../models/product.dart';
import '../models/user.dart';
import '../models/order.dart';
import '../models/cart_item.dart';
import '../utils/constants.dart';

class StaticDataService {
  static List<Product> getProducts() {
    return [
      Product(
        id: '1',
        name: 'Fresh Whole Milk',
        price: 3.99,
        image: AppConstants.milkImages[0],
        freshnessDate: DateTime.now().add(const Duration(days: 3)),
        description: 'Fresh, creamy whole milk from grass-fed cows. Rich in nutrients and perfect for your daily needs.',
        supplier: 'Green Valley Farm',
        rating: 4.8,
        reviewCount: 145,
        isOrganic: true,
        category: 'Whole Milk',
      ),
      Product(
        id: '2',
        name: 'Organic Low-Fat Milk',
        price: 4.49,
        image: AppConstants.milkImages[1],
        freshnessDate: DateTime.now().add(const Duration(days: 4)),
        description: 'Certified organic low-fat milk with all the goodness and half the fat.',
        supplier: 'Organic Dairy Co.',
        rating: 4.6,
        reviewCount: 89,
        isOrganic: true,
        category: 'Low-Fat Milk',
      ),
      Product(
        id: '3',
        name: 'Premium A2 Milk',
        price: 5.99,
        image: AppConstants.milkImages[2],
        freshnessDate: DateTime.now().add(const Duration(days: 2)),
        description: 'Premium A2 protein milk that is easier to digest and naturally pure.',
        supplier: 'Pure Milk Farms',
        rating: 4.9,
        reviewCount: 67,
        isOrganic: false,
        category: 'A2 Milk',
      ),
      Product(
        id: '4',
        name: 'Fresh Almond Milk',
        price: 3.79,
        image: AppConstants.milkImages[3],
        freshnessDate: DateTime.now().add(const Duration(days: 7)),
        description: 'Creamy plant-based almond milk, perfect for lactose-intolerant individuals.',
        supplier: 'Nature\'s Best',
        rating: 4.4,
        reviewCount: 112,
        isOrganic: true,
        category: 'Plant-Based',
      ),
      Product(
        id: '5',
        name: 'Buffalo Milk',
        price: 4.99,
        image: AppConstants.milkImages[4],
        freshnessDate: DateTime.now().add(const Duration(days: 2)),
        description: 'Rich and creamy buffalo milk with higher protein content than regular milk.',
        supplier: 'Heritage Dairy',
        rating: 4.7,
        reviewCount: 78,
        isOrganic: false,
        category: 'Buffalo Milk',
      ),
    ];
  }

  static User getCurrentUser() {
    return User(
      id: 'user_1',
      name: 'John Doe',
      email: 'john.doe@email.com',
      phone: '+1 234 567 8900',
      profileImage: AppConstants.defaultProfileImage,
      addresses: [
        Address(
          id: 'addr_1',
          title: 'Home',
          street: '123 Main Street',
          city: 'New York',
          state: 'NY',
          zipCode: '10001',
          isDefault: true,
        ),
        Address(
          id: 'addr_2',
          title: 'Work',
          street: '456 Business Ave',
          city: 'New York',
          state: 'NY',
          zipCode: '10002',
          isDefault: false,
        ),
      ],
      paymentMethods: [
        PaymentMethod(
          id: 'pm_1',
          type: 'Visa',
          lastFour: '1234',
          expiryDate: '12/25',
          isDefault: true,
        ),
        PaymentMethod(
          id: 'pm_2',
          type: 'Mastercard',
          lastFour: '5678',
          expiryDate: '06/26',
          isDefault: false,
        ),
      ],
    );
  }

  static List<Order> getRecentOrders() {
    final products = getProducts();
    return [
      Order(
        id: 'order_1',
        status: 'Delivered',
        orderDate: DateTime.now().subtract(const Duration(days: 2)),
        expectedDelivery: DateTime.now().subtract(const Duration(days: 1)),
        items: [
          CartItem(product: products[0], quantity: 2),
          CartItem(product: products[1], quantity: 1),
        ],
        totalAmount: 12.47,
        deliveryAddress: '123 Main Street, New York, NY 10001',
      ),
      Order(
        id: 'order_2',
        status: 'In Transit',
        orderDate: DateTime.now().subtract(const Duration(days: 1)),
        expectedDelivery: DateTime.now().add(const Duration(hours: 6)),
        items: [
          CartItem(product: products[2], quantity: 1),
        ],
        totalAmount: 5.99,
        deliveryAddress: '123 Main Street, New York, NY 10001',
      ),
    ];
  }
}