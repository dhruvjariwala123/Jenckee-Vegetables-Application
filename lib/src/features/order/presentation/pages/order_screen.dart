import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart'; // For date formatting
import 'package:jenckee_vegetables_first_app/src/core/service_locator.dart';
import 'package:jenckee_vegetables_first_app/src/core/uitls/show_normal_snackbar.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/entities/cart_entity.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/domain/entities/order_entity.dart';
import 'package:uuid/uuid.dart';
import '../bloc/order_bloc.dart';

class OrderScreen extends StatefulWidget {
  final CartEntity cart;
  final String userId;

  const OrderScreen({super.key, required this.cart, required this.userId});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  String deliveryDate = "Loading...";

  @override
  void initState() {
    super.initState();
    // Trigger the Bloc event to fetch the order schedule
    context.read<OrderBloc>().add(FetchOrderScheduleEvent(DateTime.now()));
  }

  @override
  Widget build(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width > 600;
    double margin = isDesktop ? 50 : 0;

    double totalDiscount = widget.cart.products.fold(
      0.0,
      (sum, product) => sum + product.discountAmount,
    );

    double totalPrice = widget.cart.products.fold(0.0, (sum, product) {
      double price;
      if (product.selectedPacketSize.unit == "gram") {
        price = (product.selectedPacketSize.quantity *
                product.selectedPacketSize.selectedCount *
                product.price) /
            1000;
      } else {
        price = product.selectedPacketSize.quantity *
            product.selectedPacketSize.selectedCount *
            product.price;
      }
      return sum + price;
    });

    double finalPayable = widget.cart.products.fold(
      0.0,
      (sum, product) => sum + product.finalPrice,
    );

    return Scaffold(
      appBar: AppBar(title: const Text("Order Details")),
      body: BlocConsumer<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state is OrderScheduleLoadedState) {
            // Update delivery date based on fetched data
            setState(() {
              deliveryDate = _calculateDeliveryDate(state);
            });
          } else if (state is OrderScheduleErrorState) {
            deliveryDate = "Failed to load delivery date";
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is PlaceOrderSuccessState) {
            Navigator.of(context)
                .pushNamedAndRemoveUntil('/', (route) => false);

            // Show the SnackBar after a short delay to ensure navigation completes
            Future.delayed(const Duration(milliseconds: 250), () {
              showNormalSnackBar(
                  context: context,
                  content: Text("Order placed successfully!"),
                  backColor: Colors.green);
            });
          } else if (state is PlaceOrderErrorState) {
            showNormalSnackBar(
                context: context,
                content: Text(state.message),
                backColor: Colors.red);
          }
        },
        builder: (context, state) {
          if (state is OrderScheduleLoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is OrderScheduleErrorState) {
            return Center(child: Text(state.message));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Padding(
              padding: EdgeInsets.all(margin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Order Details",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  _buildPriceRow(
                      "Total Price", "₹${totalPrice.toStringAsFixed(2)}"),
                  _buildPriceRow("Total Discount",
                      "- ₹${totalDiscount.toStringAsFixed(2)}"),

                  const Divider(thickness: 1, color: Colors.grey),
                  _buildPriceRow(
                    "Amount Payable",
                    "₹${finalPayable.toStringAsFixed(2)}",
                    isBold: true,
                  ),

                  const SizedBox(height: 16),

                  _buildDeliveryRow(), // Delivery date section

                  const SizedBox(height: 24),

                  // Place Order Button
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        final orderEntity = OrderEntity(
                          id: ServiceManager.sl<Uuid>().v4().toString(),
                          discount: totalDiscount,
                          grossAmount: totalPrice,
                          totalAmount: finalPayable,
                          orderDate:
                              DateFormat('dd-MM-yyyy').format(DateTime.now()),
                          paymentStatus: "unpaid",
                          products: widget.cart.products,
                          status: "in process",
                          userId: widget.userId,
                        );
                        print(orderEntity.toJson());
                        BlocProvider.of<OrderBloc>(context)
                            .add(PlaceOrderEvent(orderEntity, widget.cart.id));
                      },
                      child: const Text(
                        "Place Order",
                        // style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Helper method to build price detail rows
  Widget _buildPriceRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to build the delivery date row
  Widget _buildDeliveryRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Delivery Date",
            style: TextStyle(fontSize: 16, color: Colors.red),
          ),
          Text(
            deliveryDate,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red),
          ),
        ],
      ),
    );
  }

  String _calculateDeliveryDate(OrderScheduleLoadedState state) {
    final now = TimeOfDay.now();

    // Parse the last time for order from String to TimeOfDay
    final lastTimeParts = state.schedule.timeline.split(':');
    final lastTimeForOrder = TimeOfDay(
      hour: int.parse(lastTimeParts[0]),
      minute: int.parse(lastTimeParts[1]),
    );

    // Parse delivery dates from String to DateTime using the appropriate format
    final deliveryDateBeforeTimeline = DateFormat('dd-MM-yyyy')
        .parse(state.schedule.deliveryDateBeforeTimeline);
    final deliveryDateAfterTimeline = DateFormat('dd-MM-yyyy')
        .parse(state.schedule.deliveryDateAfterTimeline);
    print("hour : ${lastTimeForOrder.hour}");
    print("minute : ${lastTimeForOrder.minute}");
    print("now : $now");
    // Calculate the delivery date based on the fetched schedule
    if (now.hour < lastTimeForOrder.hour ||
        (now.hour == lastTimeForOrder.hour &&
            now.minute <= lastTimeForOrder.minute)) {
      return DateFormat('dd MMM yyyy').format(deliveryDateBeforeTimeline);
    } else {
      return DateFormat('dd MMM yyyy').format(deliveryDateAfterTimeline);
    }
  }

  // Place the order
  void _placeOrder(BuildContext context) {
    // Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);

    // // Show the SnackBar after a short delay to ensure navigation completes
    // Future.delayed(Duration(milliseconds: 300), () {
    //   showNormalSnackBar(
    //       context: context,
    //       content: Text("Order placed successfully!"),
    //       backColor: Colors.green);
    // });
  }
}
