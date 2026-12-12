import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/arisan.dart';

class ArisanProvider extends ChangeNotifier {
  final List<Arisan> _all = [];
  String _search = '';
  String _filter = 'Semua';

  List<Arisan> get arisans => _all;
  String get filterStatus => _filter;

  ArisanProvider() {
    loadArisan();
  }

  List<Arisan> get filteredArisans {
    var list = _all;
    if (_filter == 'Belum Bayar') list = list.where((e) => !e.isDone).toList();
    if (_filter == 'Sudah Bayar') list = list.where((e) => e.isDone).toList();
    if (_search.isNotEmpty) {
      list = list.where((e) => e.nama.toLowerCase().contains(_search.toLowerCase())).toList();
    }
    return list;
  }

  int get totalArisan => _all.length;
  int get totalPerBulan => _all.fold(0, (sum, e) => sum + e.nominal);
  int get belumBayarCount => _all.where((e) => !e.isDone).length;

  void setSearch(String v) { _search = v; notifyListeners(); }
  void setFilter(String v) { _filter = v; notifyListeners(); }

  Future<void> loadArisan() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('arisan_list');
    if (data != null) {
      final List<dynamic> jsonList = jsonDecode(data);
      _all.clear();
      _all.addAll(jsonList.map((e) => Arisan.fromJson(e)).toList());
      notifyListeners();
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('arisan_list', jsonEncode(_all.map((e) => e.toJson()).toList()));
  }

  void addArisan(String nama, String owner, int nominal, String tanggalBayar, String caraBayar) {
    _all.add(Arisan(id: DateTime.now().millisecondsSinceEpoch, nama: nama, owner: owner, nominal: nominal, tanggalBayar: tanggalBayar, caraBayar: caraBayar, isDone: false));
    _save();
    notifyListeners();
  }

  void updateArisan(int? id, String nama, String owner, int nominal, String tanggalBayar, String caraBayar, {bool? isDone}) {
    final i = _all.indexWhere((e) => e.id == id);
    if (i != -1) {
      _all[i] = _all[i].copyWith(nama: nama, owner: owner, nominal: nominal, tanggalBayar: tanggalBayar, caraBayar: caraBayar, isDone: isDone ?? _all[i].isDone);
      _save();
      notifyListeners();
    }
  }

  void toggleSudahBayar(int? id) {
    final i = _all.indexWhere((e) => e.id == id);
    if (i != -1) {
      _all[i] = _all[i].copyWith(isDone: !_all[i].isDone);
      _save();
      notifyListeners();
    }
  }

  void deleteArisan(int? id) {
    _all.removeWhere((e) => e.id == id);
    _save();
    notifyListeners();
  }
}