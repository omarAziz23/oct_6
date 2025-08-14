part of 'cart_cubit.dart';

@immutable
sealed class CartState {}

final class CartInitial extends CartState {}

final class CartUpdated extends CartState {}

final class CartOrdersLoading extends CartState {}

final class CartOrdersSuccess extends CartState {
  final List<ProductItemModel> orders;

  CartOrdersSuccess({required this.orders});
}

final class CartOrdersFailure extends CartState {
  final String message;

  CartOrdersFailure({required this.message});
}

final class PaymentMethodsLoading extends CartState {}

final class PaymentMethodsSuccess extends CartState {
  final PaymentAndBranchModel paymentAndBranch;

  PaymentMethodsSuccess({required this.paymentAndBranch});
}

final class PaymentMethodsFailure extends CartState {
  final String message;

  PaymentMethodsFailure({required this.message});
}

final class SelectedPayment extends CartState {}

final class AddDiscount extends CartState {}

final class SelectedBranch extends CartState {}

final class RegisterStoreOrderLoading extends CartState {}

final class RegisterStoreOrderSuccess extends CartState {}

final class RegisterStoreOrderFailure extends CartState {
  final String message;

  RegisterStoreOrderFailure({required this.message});
}
