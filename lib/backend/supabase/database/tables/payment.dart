import '../database.dart';

class PaymentTable extends SupabaseTable<PaymentRow> {
  @override
  String get tableName => 'Payment';

  @override
  PaymentRow createRow(Map<String, dynamic> data) => PaymentRow(data);
}

class PaymentRow extends SupabaseDataRow {
  PaymentRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PaymentTable();

  int get paymentId => getField<int>('payment_id')!;
  set paymentId(int value) => setField<int>('payment_id', value);

  int get orderId => getField<int>('order_id')!;
  set orderId(int value) => setField<int>('order_id', value);

  String get paymentMethod => getField<String>('payment_method')!;
  set paymentMethod(String value) => setField<String>('payment_method', value);

  double? get paymentAmount => getField<double>('payment_amount');
  set paymentAmount(double? value) => setField<double>('payment_amount', value);

  String? get paymentStatus => getField<String>('payment_status');
  set paymentStatus(String? value) => setField<String>('payment_status', value);

  DateTime? get paymentDate => getField<DateTime>('payment_date');
  set paymentDate(DateTime? value) => setField<DateTime>('payment_date', value);
}
