import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/features/store/data/models/payment_and_branch_model.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/data/models/store_order_request.dart';
import 'package:october_6/features/store/data/repo/store_hive.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(this.storeRepo) : super(CartInitial()) {
    discountCodeController = TextEditingController();
  }

  final StoreRepo storeRepo;
  PayMethod? selectedPayMethod;
  PayBranch? selectedBranch;
  String? discountCode;
  late final TextEditingController discountCodeController;
  bool isInSetting = false;

  void setIsInSetting({required bool isInSetting}) {
    this.isInSetting = isInSetting;
    emit(AddDiscount());
  }

  Future<void> addToCart(ProductItemModel product) async {
    try {
      await StoreHive.addOrder(product: product);
      ToastHelper.showSuccessToast('تمت الاضافة الي السلة');
      emit(CartUpdated());
    } catch (e) {
      ToastHelper.showErrorToast(e.toString());
    }
  }

  Future<void> removeFromCart(ProductItemModel product) async {
    await StoreHive.removeOrder(product.courseId);
    emit(CartUpdated());
  }

  Future<void> registerStoreOrder() async {
    final List<ProductItemModel> orders = StoreHive.loadOrders();
    if (orders.isEmpty) {
      ToastHelper.showErrorToast('السلة فارغه الرجاء اضافة منتجات');
      return;
    }
    if (selectedPayMethod == null) {
      ToastHelper.showErrorToast('الرجاء اختيار طريقة الدفع');
      return;
    }
    if (selectedBranch == null && selectedPayMethod!.id == 1) {
      ToastHelper.showErrorToast('الرجاء اختيار الفرع');
      return;
    }
    final StoreOrderRequest request = StoreOrderRequest(
      id: 0,
      clientId: SharedPrefHelper.getInt(key: SharedPrefKeys.userId),
      payMethodId: selectedPayMethod!.id,
      branchId: selectedBranch!.id,
      storeOrderRequestDto: orders.map(
        (order) {
          return StoreOrderRequestDto(
            id: 0,
            courseId: order.courseId,
            productId: 0,
            price: order.discount != null && order.discount! > 0 ? order.priceAfterDiscount?.toDouble() ?? 0 : order.price?.toDouble() ?? 0,
            quantity: 1,
            discount: order.discount?.toDouble() ?? 0,
            discountType: order.discountTypeId ?? 1,
          );
        },
      ).toList(),
    );

    emit(RegisterStoreOrderLoading());
    final result = await storeRepo.registerStoreOrder(
      request: request,
    );
    result.fold(
      (failure) => emit(
        RegisterStoreOrderFailure(message: failure.errorMessage),
      ),
      (successMessage) async {
        emit(RegisterStoreOrderSuccess());
        await StoreHive.clearHiveBox();
        selectedPayMethod = null;
        selectedBranch = null;
        emit(CartUpdated());
      },
    );
  }

  Future<void> getPaymentMethods() async {
    emit(PaymentMethodsLoading());
    final result = await storeRepo.getPaymentMethods();
    result.fold(
      (failure) => emit(
        PaymentMethodsFailure(
          message: failure.errorMessage,
        ),
      ),
      (paymentAndBranch) => emit(
        PaymentMethodsSuccess(paymentAndBranch: paymentAndBranch),
      ),
    );
  }

  void selectPayMethod({required PayMethod payMethod}) {
    selectedPayMethod = payMethod;
    emit(SelectedPayment());
  }

  void selectBranch({required PayBranch branch}) {
    selectedBranch = branch;
    emit(SelectedBranch());
  }

  void addDiscountCode() {
    discountCode = discountCodeController.text.trim();
    emit(AddDiscount());
  }

  void removeDiscountCode() {
    discountCode = null;
    discountCodeController.clear();
    emit(AddDiscount());
  }
}
