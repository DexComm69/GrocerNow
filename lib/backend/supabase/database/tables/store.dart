import '../database.dart';

class StoreTable extends SupabaseTable<StoreRow> {
  @override
  String get tableName => 'store';

  @override
  StoreRow createRow(Map<String, dynamic> data) => StoreRow(data);
}

class StoreRow extends SupabaseDataRow {
  StoreRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => StoreTable();

  String? get storeId => getField<String>('store_id');
  set storeId(String? value) => setField<String>('store_id', value);

  String get storeName => getField<String>('store_name')!;
  set storeName(String value) => setField<String>('store_name', value);

  String? get ownerName => getField<String>('owner_name');
  set ownerName(String? value) => setField<String>('owner_name', value);

  String? get storeEmail => getField<String>('store_email');
  set storeEmail(String? value) => setField<String>('store_email', value);

  String? get storePhone => getField<String>('store_phone');
  set storePhone(String? value) => setField<String>('store_phone', value);

  String? get storeAddress => getField<String>('store_address');
  set storeAddress(String? value) => setField<String>('store_address', value);

  String? get storeImage => getField<String>('store_image');
  set storeImage(String? value) => setField<String>('store_image', value);

  String? get storeStatus => getField<String>('store_status');
  set storeStatus(String? value) => setField<String>('store_status', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
