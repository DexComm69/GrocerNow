import '../database.dart';

class DeliveryTable extends SupabaseTable<DeliveryRow> {
  @override
  String get tableName => 'Delivery';

  @override
  DeliveryRow createRow(Map<String, dynamic> data) => DeliveryRow(data);
}

class DeliveryRow extends SupabaseDataRow {
  DeliveryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => DeliveryTable();

  int get deliveryId => getField<int>('delivery_id')!;
  set deliveryId(int value) => setField<int>('delivery_id', value);

  int get orderId => getField<int>('order_id')!;
  set orderId(int value) => setField<int>('order_id', value);

  String? get driverId => getField<String>('driver_id');
  set driverId(String? value) => setField<String>('driver_id', value);

  String? get deliveryStatus => getField<String>('delivery_status');
  set deliveryStatus(String? value) =>
      setField<String>('delivery_status', value);

  DateTime? get pickupDate => getField<DateTime>('pickup_date');
  set pickupDate(DateTime? value) => setField<DateTime>('pickup_date', value);

  DateTime? get deliveredDate => getField<DateTime>('delivered_date');
  set deliveredDate(DateTime? value) =>
      setField<DateTime>('delivered_date', value);
}
