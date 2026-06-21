import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:khalti_checkout_flutter/khalti_checkout_flutter.dart';
import 'package:thali_customer/const/api_const.dart';
import 'package:thali_customer/const/app_const.dart';
import 'package:thali_customer/const/text_style_const.dart';
import 'package:thali_customer/controllers/orders/orders_controller.dart';
import 'package:thali_customer/views/Dashboard/dashboard.dart';
import '../../widget/button_widget.dart';
import 'package:esewa_flutter/esewa_flutter.dart';

class OrderPlacedSucessfullyPage extends StatefulWidget {
  final int amount;
  const OrderPlacedSucessfullyPage({super.key, required this.amount});

  @override
  State<OrderPlacedSucessfullyPage> createState() =>
      _OrderPlacedSucessfullyPageState();
}

class _OrderPlacedSucessfullyPageState
    extends State<OrderPlacedSucessfullyPage> {
  final ordercontroller = Get.put(OrderController());

  Khalti? khaltiSDK;
  PaymentResult? paymentResult;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    // _initializeKhalti();
  }

  /// Fetch PIDX from backend and initialize Khalti
  Future<void> _initializeKhalti() async {
    try {
      // 1️⃣ Fetch PIDX from Node.js backend
      final response = await http.post(
        Uri.parse(Api.GET_PID),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "amount": 1000, // amount in paisa
          "purchaseOrderId": "order-${DateTime.now().millisecondsSinceEpoch}",
          "purchaseOrderName": "Food Order",
        }),
      );

      final data = jsonDecode(response.body);

      if (data["success"] != true || data["pidx"] == null) {
        throw Exception("Failed to get PIDX: ${data["error"]}");
      }

      final String pidx = data["pidx"];

      // 2️⃣ Initialize Khalti SDK
      final payConfig = KhaltiPayConfig(
        publicKey: "test_public_key_dd23da7078934b28bb37ba90b11d9b1e",
        pidx: pidx,
        environment: Environment.test,
      );

      khaltiSDK = await Khalti.init(
        enableDebugging: true,
        payConfig: payConfig,
        onPaymentResult: (result, khalti) {
          log(result.toString());
          setState(() => paymentResult = result);

          if (result.payload?.status == "Completed") {
            ordercontroller.payBill(amount: widget.amount);
          }

          khalti.close(context);
        },

        onReturn: () {
          ordercontroller.payBill(amount: widget.amount);
        },
        onMessage:
            (
              khalti, {
              description,
              statusCode,
              event,
              needsPaymentConfirmation,
            }) async {
              log(
                "Description: $description, Status: $statusCode, Event: $event",
              );
              khalti.close(context);
            },
      );
    } catch (e) {
      log("Khalti Init Error: $e");
      Get.snackbar(
        "Payment Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: pagesPadding,
        child: Column(
          children: [
            SvgPicture.asset("assets/images/orderPlacedSucess.svg"),
            Text(
              "Order Placed Successfully",
              style: ThalliTextStyle.poppins400.copyWith(
                fontSize: 25,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 20),

            // ADD ITEMS BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: CustomeButton(
                buttonTitle: "Add Items",
                borderRadius: 100,
                textColor: Colors.black,
                onTap: () => Get.to(() => Dashboard()),
                buttonColors: const Color(0xffFBDE3F),
              ),
            ),

            EsewaPayButton(
              paymentConfig: ESewaConfig.dev(
                amount: widget.amount.toDouble(), // amount in paisa
                successUrl: 'https://developer.esewa.com.np/success',
                failureUrl: 'https://developer.esewa.com.np/failure',
                secretKey: '8gBm/:&EnhH.1/q', // ePay-v2 secret key (DEV)
                productCode:
                    'EPAYTEST', // optional for dev (defaults to EPAYTEST)
              ),
              onSuccess: (resp) =>
                  ordercontroller.payBill(amount: widget.amount),
              onFailure: (message) => print('Failed: $message'),
            ),
            const SizedBox(height: 40),

            // SHOW PAYMENT RESULT
            if (paymentResult != null) ...[
              Text("Payment Status: ${paymentResult!.payload?.status}"),
              Text("Paid Amount: ${paymentResult!.payload?.totalAmount}"),
              Text("Transaction ID: ${paymentResult!.payload?.transactionId}"),
            ],
          ],
        ),
      ),
    );
  }
}
