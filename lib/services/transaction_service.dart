import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/transaction.dart';

class TransactionService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<Transaction>> getTransactions() async {
    final response = await _supabase
        .from('transactions')
        .select()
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
        .select()
        .single();

    return Transaction.fromJson(response);
  }

  Future<void> deleteTransaction(String id) async {
    await _supabase.from('transactions').delete().eq('id', id);
  }
}
