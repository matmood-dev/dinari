import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/transaction.dart';

class TransactionService {
  final SupabaseClient _supabase = Supabase.instance.client;

  String get _userId => _supabase.auth.currentUser!.id;

  Future<List<Transaction>> getTransactions() async {
    final response = await _supabase
        .from('transactions')
        .select()
        .eq('user_id', _userId)
        .order('date', ascending: false);

    return (response as List)
        .map((json) => Transaction.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<Transaction> addTransaction({
    required String title,
    required double amount,
    required TransactionType type,
    required TransactionCategory category,
    required DateTime date,
    String? note,
  }) async {
    final response = await _supabase
        .from('transactions')
        .insert({
          'user_id': _userId,
          'title': title,
          'amount': amount,
          'type': type == TransactionType.income ? 'income' : 'expense',
          'category': category.name,
          'date': date.toIso8601String(),
          'note': note,
        })
        .select()
        .single();

    return Transaction.fromJson(response);
  }

  Future<Transaction> updateTransaction({
    required String id,
    required String title,
    required double amount,
    required TransactionType type,
    required TransactionCategory category,
    required DateTime date,
    String? note,
  }) async {
    final response = await _supabase
        .from('transactions')
        .update({
          'title': title,
          'amount': amount,
          'type': type == TransactionType.income ? 'income' : 'expense',
          'category': category.name,
          'date': date.toIso8601String(),
          'note': note,
        })
        .eq('id', id)
        .eq('user_id', _userId)
        .select()
        .single();

    return Transaction.fromJson(response);
  }

  Future<void> deleteTransaction(String id) async {
    await _supabase
        .from('transactions')
        .delete()
        .eq('id', id)
        .eq('user_id', _userId);
  }
}
