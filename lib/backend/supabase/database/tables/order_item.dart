import '../database.dart';

class OrderItemTable extends SupabaseTable<OrderItemRow> {
  @override
  String get tableName => 'order_item';

  @override
  OrderItemRow createRow(Map<String, dynamic> data) => OrderItemRow(data);
}

class OrderItemRow extends SupabaseDataRow {
  OrderItemRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrderItemTable();

  String? get itemId => getField<String>('item_id');
  set itemId(String? value) => setField<String>('item_id', value);

  String get orderId => getField<String>('order_id')!;
  set orderId(String value) => setField<String>('order_id', value);

  String get prodId => getField<String>('prod_id')!;
  set prodId(String value) => setField<String>('prod_id', value);

  int get itemQty => getField<int>('item_qty')!;
  set itemQty(int value) => setField<int>('item_qty', value);

  double get itemUnitPrice => getField<double>('item_unit_price')!;
  set itemUnitPrice(double value) => setField<double>('item_unit_price', value);

  double get itemSubtotal => getField<double>('item_subtotal')!;
  set itemSubtotal(double value) => setField<double>('item_subtotal', value);

  String? get storeId => getField<String>('store_id');
  set storeId(String? value) => setField<String>('store_id', value);
}
