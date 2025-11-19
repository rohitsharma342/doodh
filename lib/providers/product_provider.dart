import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/static_data_service.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  String _searchQuery = '';
  String _selectedCategory = 'All';
  bool _showOnlyOrganic = false;
  double _maxPrice = 10.0;
  bool _isLoading = false;

  List<Product> get products => _filteredProducts;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  bool get showOnlyOrganic => _showOnlyOrganic;
  double get maxPrice => _maxPrice;
  bool get isLoading => _isLoading;

  List<String> get categories {
    final cats = ['All'];
    cats.addAll(_products.map((p) => p.category).toSet().toList());
    return cats;
  }

  ProductProvider() {
    loadProducts();
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    _products = StaticDataService.getProducts();
    _applyFilters();
    
    _isLoading = false;
    notifyListeners();
  }

  void searchProducts(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void toggleOrganicFilter(bool value) {
    _showOnlyOrganic = value;
    _applyFilters();
    notifyListeners();
  }

  void setMaxPrice(double price) {
    _maxPrice = price;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredProducts = _products.where((product) {
      bool matchesSearch = _searchQuery.isEmpty ||
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.supplier.toLowerCase().contains(_searchQuery.toLowerCase());
      
      bool matchesCategory = _selectedCategory == 'All' ||
          product.category == _selectedCategory;
      
      bool matchesOrganic = !_showOnlyOrganic || product.isOrganic;
      
      bool matchesPrice = product.price <= _maxPrice;
      
      return matchesSearch && matchesCategory && matchesOrganic && matchesPrice;
    }).toList();
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategory = 'All';
    _showOnlyOrganic = false;
    _maxPrice = 10.0;
    _applyFilters();
    notifyListeners();
  }
}