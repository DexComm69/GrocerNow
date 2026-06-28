import '../database.dart';

class CartWithProductTable extends SupabaseTable<CartWithProductRow> {
  @override
  String get tableName => 'cart_with_product';

  @override
  CartWithProductRow createRow(Map<String, dynamic> data) =>
      CartWithProductRow(data);
}

class CartWithProductRow extends SupabaseDataRow {
  CartWithProductRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CartWithProductTable();

  String? get cartId => getField<String>('cart_id');
  set cartId(String? value) => setField<String>('cart_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get cartQuantity => getField<int>('cart_quantity');
  set cartQuantity(int? value) => setField<int>('cart_quantity', value);

  String? get prodId => getField<String>('prod_id');
  set prodId(String? value) => setField<String>('prod_id', value);

  String? get prodName => getField<String>('prod_name');
  set prodName(String? value) => setField<String>('prod_name', value);

  double? get prodPrice => getField<double>('prod_price');
  set prodPrice(double? value) => setField<double>('prod_price', value);

  String? get prodImage => getField<String>('prod_image');
  set prodImage(String? value) => setField<String>('prod_image', value);

  String? get prodUnit => getField<String>('prod_unit');
  set prodUnit(String? value) => setField<String>('prod_unit', value);
}
