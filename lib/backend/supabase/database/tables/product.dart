import '../database.dart';

class ProductTable extends SupabaseTable<ProductRow> {
  @override
  String get tableName => 'product';

  @override
  ProductRow createRow(Map<String, dynamic> data) => ProductRow(data);
}

class ProductRow extends SupabaseDataRow {
  ProductRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ProductTable();

  String? get prodId => getField<String>('prod_id');
  set prodId(String? value) => setField<String>('prod_id', value);

  String get storeId => getField<String>('store_id')!;
  set storeId(String value) => setField<String>('store_id', value);

  String get prodName => getField<String>('prod_name')!;
  set prodName(String value) => setField<String>('prod_name', value);

  String get prodCategory => getField<String>('prod_category')!;
  set prodCategory(String value) => setField<String>('prod_category', value);

  double get prodPrice => getField<double>('prod_price')!;
  set prodPrice(double value) => setField<double>('prod_price', value);

  String? get prodUnit => getField<String>('prod_unit');
  set prodUnit(String? value) => setField<String>('prod_unit', value);

  int? get prodQty => getField<int>('prod_qty');
  set prodQty(int? value) => setField<int>('prod_qty', value);

  String? get prodImage => getField<String>('prod_image');
  set prodImage(String? value) => setField<String>('prod_image', value);

  String? get prodDesc => getField<String>('prod_desc');
  set prodDesc(String? value) => setField<String>('prod_desc', value);

  bool? get isAvailable => getField<bool>('is_available');
  set isAvailable(bool? value) => setField<bool>('is_available', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get storeName => getField<String>('store_name');
  set storeName(String? value) => setField<String>('store_name', value);
}
