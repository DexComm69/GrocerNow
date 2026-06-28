import '../database.dart';

class DeliveryTable extends SupabaseTable<DeliveryRow> {
  @override
  String get tableName => 'delivery';

  @override
  DeliveryRow createRow(Map<String, dynamic> data) => DeliveryRow(data);
}

class DeliveryRow extends SupabaseDataRow {
  DeliveryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => DeliveryTable();

  String? get deliveryId => getField<String>('delivery_id');
  set deliveryId(String? value) => setField<String>('delivery_id', value);

  String get orderId => getField<String>('order_id')!;
  set orderId(String value) => setField<String>('order_id', value);

  String? get deliveryStatus => getField<String>('delivery_status');
  set deliveryStatus(String? value) =>
      setField<String>('delivery_status', value);

  DateTime? get estimatedTime => getField<DateTime>('estimated_time');
  set estimatedTime(DateTime? value) =>
      setField<DateTime>('estimated_time', value);

  DateTime? get dispatchedAt => getField<DateTime>('dispatched_at');
  set dispatchedAt(DateTime? value) =>
      setField<DateTime>('dispatched_at', value);

  DateTime? get deliveredAt => getField<DateTime>('delivered_at');
  set deliveredAt(DateTime? value) => setField<DateTime>('delivered_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
