import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cart_widget.dart' show CartWidget;
import 'dart:async';
import 'package:flutter/material.dart';

class CartModel extends FlutterFlowModel<CartWidget> {
  ///  Local state fields for this page.

  int cartQuantityCount = 0;

  List<CartWithProductRow> cartData = [];
  void addToCartData(CartWithProductRow item) => cartData.add(item);
  void removeFromCartData(CartWithProductRow item) => cartData.remove(item);
  void removeAtIndexFromCartData(int index) => cartData.removeAt(index);
  void insertAtIndexInCartData(int index, CartWithProductRow item) =>
      cartData.insert(index, item);
  void updateCartDataAtIndex(
          int index, Function(CartWithProductRow) updateFn) =>
      cartData[index] = updateFn(cartData[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in cart widget.
  List<CartWithProductRow>? cartProductResult;
  Completer<List<CartWithProductRow>>? requestCompleter;
  // Stores action output result for [Backend Call - Query Rows] action in minusButton widget.
  List<CartWithProductRow>? cartProduct;
  // Stores action output result for [Backend Call - Query Rows] action in plusButton widget.
  List<CartWithProductRow>? plusCartProduct;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
