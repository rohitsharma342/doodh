import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/order.dart';
import '../services/static_data_service.dart';

class UserProvider with ChangeNotifier {
  User? _user;
  List<Order> _orders = [];
  bool _isLoading = false;

  User? get user => _user;
  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;

  UserProvider() {
    loadUser();
  }

  Future<void> loadUser() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    _user = StaticDataService.getCurrentUser();
    _orders = StaticDataService.getRecentOrders();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    String? email,
    String? phone,
  }) async {
    if (_user == null) return;
    
    _user = User(
      id: _user!.id,
      name: name ?? _user!.name,
      email: email ?? _user!.email,
      phone: phone ?? _user!.phone,
      profileImage: _user!.profileImage,
      addresses: _user!.addresses,
      paymentMethods: _user!.paymentMethods,
    );
    
    notifyListeners();
  }

  Future<void> addAddress(Address address) async {
    if (_user == null) return;
    
    final updatedAddresses = List<Address>.from(_user!.addresses);
    updatedAddresses.add(address);
    
    _user = User(
      id: _user!.id,
      name: _user!.name,
      email: _user!.email,
      phone: _user!.phone,
      profileImage: _user!.profileImage,
      addresses: updatedAddresses,
      paymentMethods: _user!.paymentMethods,
    );
    
    notifyListeners();
  }

  Future<void> removeAddress(String addressId) async {
    if (_user == null) return;
    
    final updatedAddresses = _user!.addresses
        .where((address) => address.id != addressId)
        .toList();
    
    _user = User(
      id: _user!.id,
      name: _user!.name,
      email: _user!.email,
      phone: _user!.phone,
      profileImage: _user!.profileImage,
      addresses: updatedAddresses,
      paymentMethods: _user!.paymentMethods,
    );
    
    notifyListeners();
  }

  Future<void> addPaymentMethod(PaymentMethod paymentMethod) async {
    if (_user == null) return;
    
    final updatedPaymentMethods = List<PaymentMethod>.from(_user!.paymentMethods);
    updatedPaymentMethods.add(paymentMethod);
    
    _user = User(
      id: _user!.id,
      name: _user!.name,
      email: _user!.email,
      phone: _user!.phone,
      profileImage: _user!.profileImage,
      addresses: _user!.addresses,
      paymentMethods: updatedPaymentMethods,
    );
    
    notifyListeners();
  }

  Future<void> removePaymentMethod(String paymentMethodId) async {
    if (_user == null) return;
    
    final updatedPaymentMethods = _user!.paymentMethods
        .where((pm) => pm.id != paymentMethodId)
        .toList();
    
    _user = User(
      id: _user!.id,
      name: _user!.name,
      email: _user!.email,
      phone: _user!.phone,
      profileImage: _user!.profileImage,
      addresses: _user!.addresses,
      paymentMethods: updatedPaymentMethods,
    );
    
    notifyListeners();
  }

  void logout() {
    _user = null;
    _orders = [];
    notifyListeners();
  }

  List<Order> getRecentOrders({int limit = 3}) {
    return _orders.take(limit).toList();
  }
}