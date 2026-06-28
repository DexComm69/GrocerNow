import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'product_detail_widget.dart' show ProductDetailWidget;
import 'package:flutter/material.dart';

class ProductDetailModel extends FlutterFlowModel<ProductDetailWidget> {
  ///  Local state fields for this component.

  int? selectedInteger = 1;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<CartRow>? matchingCartItem;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
