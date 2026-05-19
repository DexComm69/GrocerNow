import '../database.dart';

class OrderTable extends SupabaseTable<OrderRow> {
  @override
  String get tableName => 'Order';

  @override
  OrderRow createRow(Map<String, dynamic> data) => OrderRow(data);
}

class OrderRow extends SupabaseDataRow {
  OrderRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrderTable();

  int get orderId => getField<int>('order_id')!;
  set orderId(int value) => setField<int>('order_id', value);

  String get custId => getField<String>('cust_id')!;
  set custId(String value) => setField<String>('cust_id', value);

  int get storeId => getField<int>('store_id')!;
  set storeId(int value) => setField<int>('store_id', value);

  String? get orderStatus => getField<String>('order_status');
  set orderStatus(String? value) => setField<String>('order_status', value);

  double? get orderTotal => getField<double>('order_total');
  set orderTotal(double? value) => setField<double>('order_total', value);

  DateTime? get orderDate => getField<DateTime>('order_date');
  set orderDate(DateTime? value) => setField<DateTime>('order_date', value);
}
