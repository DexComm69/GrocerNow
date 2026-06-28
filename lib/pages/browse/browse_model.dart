import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'browse_widget.dart' show BrowseWidget;
import 'package:flutter/material.dart';

class BrowseModel extends FlutterFlowModel<BrowseWidget> {
  ///  Local state fields for this page.

  List<CartRow> currentCart = [];
  void addToCurrentCart(CartRow item) => currentCart.add(item);
  void removeFromCurrentCart(CartRow item) => currentCart.remove(item);
  void removeAtIndexFromCurrentCart(int index) => currentCart.removeAt(index);
  void insertAtIndexInCurrentCart(int index, CartRow item) =>
      currentCart.insert(index, item);
  void updateCurrentCartAtIndex(int index, Function(CartRow) updateFn) =>
      currentCart[index] = updateFn(currentCart[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in browse widget.
  List<CartRow>? currentDatabaseCart;
  // State field(s) for searchBar widget.
  FocusNode? searchBarFocusNode;
  TextEditingController? searchBarTextController;
  String? Function(BuildContext, String?)? searchBarTextControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<CartRow>? refreshCart;
  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<CartRow>? matchingCartItem;
  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<CartRow>? newCart;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchBarFocusNode?.dispose();
    searchBarTextController?.dispose();
  }
}
