import 'dart:convert';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/transaction.dart';

class BackupService {
  final SupabaseClient _supabase = Supabase.instance.client;

  String get _userId => _supabase.auth.currentUser!.id;

  Future<String> exportToCsv(List<Transaction> transactions) async {
    final buffer = StringBuffer();
    buffer.writeln('Date,Title,Type,Category,Amount,Note');

    for (final t in transactions) {
      final date = DateFormat('yyyy-MM-dd').format(t.date);
      final title = _escapeCsv(t.title);
      final type = t.type == TransactionType.income ? 'Income' : 'Expense';
      final category = t.category.name;
      final amount = t.amount.toStringAsFixed(2);
      final note = _escapeCsv(t.note ?? '');
      buffer.writeln('$date,$title,$type,$category,$amount,$note');
    }

    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final file = File('${directory.path}/dinari_export_$timestamp.csv');
    await file.writeAsString(buffer.toString());

    await Share.shareXFiles([XFile(file.path)], text: 'Dinari Transactions');

    return file.path;
  }

  String _escapeCsv(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  Future<DateTime?> backup(List<Transaction> transactions) async {
    final data = transactions.map((t) => t.toJson()).toList();

    final existing = await _supabase
        .from('backups')
        .select('id')
        .eq('user_id', _userId)
        .maybeSingle();

    final now = DateTime.now().toUtc().toIso8601String();

    if (existing != null) {
      await _supabase
          .from('backups')
          .update({
            'data': jsonEncode(data),
            'updated_at': now,
          })
          .eq('user_id', _userId);
    } else {
      await _supabase.from('backups').insert({
        'user_id': _userId,
        'data': jsonEncode(data),
        'created_at': now,
        'updated_at': now,
      });
    }

    return DateTime.now();
  }

  Future<BackupInfo?> getBackupInfo() async {
    final response = await _supabase
        .from('backups')
        .select('updated_at')
        .eq('user_id', _userId)
        .maybeSingle();

    if (response == null) return null;

    return BackupInfo(
      lastBackup: DateTime.parse(response['updated_at']),
    );
  }

  Future<List<Transaction>> restore() async {
    final response = await _supabase
        .from('backups')
        .select('data')
        .eq('user_id', _userId)
        .single();

    final data = jsonDecode(response['data'] as String) as List;
    return data
        .map((json) => Transaction.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> clearTransactions() async {
    await _supabase
        .from('transactions')
        .delete()
        .eq('user_id', _userId);
  }

  Future<void> insertTransactions(List<Transaction> transactions) async {
    final userId = _userId;
    final records = transactions
        .map((t) => {
              'user_id': userId,
              'title': t.title,
              'amount': t.amount,
              'type': t.type == TransactionType.income ? 'income' : 'expense',
              'category': t.category.name,
              'date': t.date.toIso8601String(),
              'note': t.note,
            })
        .toList();

    await _supabase.from('transactions').insert(records);
  }
}

class BackupInfo {
  final DateTime lastBackup;

  BackupInfo({required this.lastBackup});
}
