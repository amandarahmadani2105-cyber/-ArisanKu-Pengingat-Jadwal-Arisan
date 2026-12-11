import 'package:flutter/material.dart';
import '../models/arisan.dart';
import '../services/db_helper.dart';

class ArisanProvider extends ChangeNotifier {
  List<Arisan> list = [];
  bool isLoading = true;
  String search = '';
  String filter = 'all';
  ArisanProvider() { loadArisan(); }
  List<Arisan> get filteredList {
    var l = list.where((e) => (e.nama + e.owner).toLowerCase().contains(search.toLowerCase())).toList();
    if (filter == 'belum') l = l.where((e) => !e.isDone).toList();
    if (filter == 'sudah') l = l.where((e) => e.isDone).toList();
    return l;
  }
  int get totalNominal => list.fold(0, (a, b) => a + b.nominal);
  int get belumBayar => list.where((e) => !e.isDone).length;
  Future<void> loadArisan() async {
    isLoading = true; notifyListeners();
    list = await DbHelper.instance.getAllArisan();
    isLoading = false; notifyListeners();
  }
  Future<void> addArisan(Arisan a) async { await DbHelper.instance.insertArisan(a); await loadArisan(); }
  Future<void> editArisan(Arisan a) async { await DbHelper.instance.updateArisan(a); await loadArisan(); }
  Future<void> toggleDone(Arisan item) async { await DbHelper.instance.updateArisan(item.copyWith(isDone: !item.isDone)); await loadArisan(); }
  Future<void> deleteArisan(int id) async { await DbHelper.instance.deleteArisan(id); await loadArisan(); }
  void setSearch(String v) { search = v; notifyListeners(); }
  void setFilter(String v) { filter = v; notifyListeners(); }
}