import '../database.dart';

class OrderItemTable extends SupabaseTable<OrderItemRow> {
  @override
  String get tableName => 'Order Item';

  @override
  OrderItemRow createRow(Map<String, dynamic> data) => OrderItemRow(data);
}

class OrderItemRow extends SupabaseDataRow {
  OrderItemRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrderItemTable();

  int get itemId => getField<int>('item_id')!;
  set itemId(int value) => setField<int>('item_id', value);

  int get orderId => getField<int>('order_id')!;
  set orderId(int value) => setField<int>('order_id', value);

  int get prodId => getField<int>('prod_id')!;
  set prodId(int value) => setField<int>('prod_id', value);

  int? get itemQty => getField<int>('item_qty');
  set itemQty(int? value) => setField<int>('item_qty', value);

  double? get itemUnitPrice => getField<double>('item_unit_price');
  set itemUnitPrice(double? value) =>
      setField<double>('item_unit_price', value);
}
