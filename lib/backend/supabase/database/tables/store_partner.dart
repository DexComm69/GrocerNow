import '../database.dart';

class StorePartnerTable extends SupabaseTable<StorePartnerRow> {
  @override
  String get tableName => 'Store Partner';

  @override
  StorePartnerRow createRow(Map<String, dynamic> data) => StorePartnerRow(data);
}

class StorePartnerRow extends SupabaseDataRow {
  StorePartnerRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => StorePartnerTable();

  int get storeId => getField<int>('store_id')!;
  set storeId(int value) => setField<int>('store_id', value);

  String get ownerId => getField<String>('owner_id')!;
  set ownerId(String value) => setField<String>('owner_id', value);

  String get storeName => getField<String>('store_name')!;
  set storeName(String value) => setField<String>('store_name', value);

  String get storeLocation => getField<String>('store_location')!;
  set storeLocation(String value) => setField<String>('store_location', value);

  String get storeContact => getField<String>('store_contact')!;
  set storeContact(String value) => setField<String>('store_contact', value);
}
