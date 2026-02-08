import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/order_model.dart';

class OrderService {
  static const String _fileName = 'orders.json';

  static Future<File> _getOrderFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$_fileName');
  }

  static Future<void> saveOrder(Order order) async {
    try {
      final file = await _getOrderFile();
      final orders = await getOrders();
      orders.add(order);

      final jsonList = orders.map((order) => order.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      print('Error saving order: $e');
      rethrow;
    }
  }

  static Future<List<Order>> getOrders() async {
    try {
      final file = await _getOrderFile();

      if (!file.existsSync()) {
        return [];
      }

      final jsonString = await file.readAsString();
      if (jsonString.isEmpty) {
        return [];
      }

      final jsonList = jsonDecode(jsonString) as List;
      return jsonList
          .map((item) => Order.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error reading orders: $e');
      return [];
    }
  }

  static Future<void> deleteOrder(String orderId) async {
    try {
      final file = await _getOrderFile();
      final orders = await getOrders();
      orders.removeWhere((order) => order.id == orderId);

      final jsonList = orders.map((order) => order.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      print('Error deleting order: $e');
      rethrow;
    }
  }

  static Future<void> clearOrders() async {
    try {
      final file = await _getOrderFile();
      if (file.existsSync()) {
        await file.delete();
      }
    } catch (e) {
      print('Error clearing orders: $e');
      rethrow;
    }
  }
}
