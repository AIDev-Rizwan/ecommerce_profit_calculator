import 'package:flutter/material.dart';

void main() {
  runApp(ProfitCalculatorApp());
}

class ProfitCalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'eCommerce Profit Calculator',
      theme: ThemeData(primarySwatch: Colors.green),
      home: ProfitCalculatorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfitCalculatorPage extends StatefulWidget {
  @override
  _ProfitCalculatorPageState createState() => _ProfitCalculatorPageState();
}

class _ProfitCalculatorPageState extends State<ProfitCalculatorPage> {
  final TextEditingController costController = TextEditingController();
  final TextEditingController sellingPriceController = TextEditingController();
  final TextEditingController shippingController = TextEditingController();
  final TextEditingController feesController = TextEditingController();

  double? profit;

  void calculateProfit() {
    double cost = double.tryParse(costController.text) ?? 0.0;
    double sellingPrice = double.tryParse(sellingPriceController.text) ?? 0.0;
    double shipping = double.tryParse(shippingController.text) ?? 0.0;
    double fees = double.tryParse(feesController.text) ?? 0.0;

    setState(() {
      profit = sellingPrice - (cost + shipping + fees);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('eCommerce Profit Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            buildTextField('Product Cost', costController),
            buildTextField('Selling Price', sellingPriceController),
            buildTextField('Shipping Cost', shippingController),
            buildTextField('Additional Fees', feesController),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateProfit,
              child: Text('Calculate Profit'),
            ),
            SizedBox(height: 20),
            if (profit != null)
              Text(
                'Profit: Rs.${profit!.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: profit! >= 0 ? Colors.green : Colors.red,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        controller: controller,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: label,
        ),
      ),
    );
  }
}
