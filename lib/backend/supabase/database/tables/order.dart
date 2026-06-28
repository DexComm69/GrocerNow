import '../database.dart';

class OrderTable extends SupabaseTable<OrderRow> {
  @override
  String get tableName => 'order';

  @override
  OrderRow createRow(Map<String, dynamic> data) => OrderRow(data);
}

class OrderRow extends SupabaseDataRow {
  OrderRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrderTable();

  String? get orderId => getField<String>('order_id');
  set orderId(String? value) => setField<String>('order_id', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  String? get orderStatus => getField<String>('order_status');
  set orderStatus(String? value) => setField<String>('order_status', value);

  double? get orderTotal => getField<double>('order_total');
  set orderTotal(double? value) => setField<double>('order_total', value);

  String get deliveryAddress => getField<String>('delivery_address')!;
  set deliveryAddress(String value) =>
      setField<String>('delivery_address', value);

  String? get orderNotes => getField<String>('order_notes');
  set orderNotes(String? value) => setField<String>('order_notes', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
