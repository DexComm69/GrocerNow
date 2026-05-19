import '../database.dart';

class ProductTable extends SupabaseTable<ProductRow> {
  @override
  String get tableName => 'Product';

  @override
  ProductRow createRow(Map<String, dynamic> data) => ProductRow(data);
}

class ProductRow extends SupabaseDataRow {
  ProductRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ProductTable();

  int get prodId => getField<int>('prod_id')!;
  set prodId(int value) => setField<int>('prod_id', value);

  int get storeId => getField<int>('store_id')!;
  set storeId(int value) => setField<int>('store_id', value);

  String get prodName => getField<String>('prod_name')!;
  set prodName(String value) => setField<String>('prod_name', value);

  String get prodCategory => getField<String>('prod_category')!;
  set prodCategory(String value) => setField<String>('prod_category', value);

  double? get prodPrice => getField<double>('prod_price');
  set prodPrice(double? value) => setField<double>('prod_price', value);

  int? get prodQty => getField<int>('prod_qty');
  set prodQty(int? value) => setField<int>('prod_qty', value);
}
