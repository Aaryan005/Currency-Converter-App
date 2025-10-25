import 'package:flutter/material.dart';
// 1. Create a variable that stores the converted currency value
// 2. create a function that multiplies the value given by the textfield
// 3. Stores the value in the variable that we created
// 4. Display the result

class CurrencyConverterMaterialPage extends StatefulWidget {
   const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() => _CurrencyConverterMaterialPageState();

}
class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
  double result =0;
  final TextEditingController textEditingController = TextEditingController();
  void convert(){
    result = double.parse(textEditingController.text) * 86;
    setState(() {});
  }


  @override
  Widget build(BuildContext context){
    print('build fn');
    final border = OutlineInputBorder(
      borderSide: const BorderSide(
        width: 2.0,
        style: BorderStyle.solid,
      ),
      borderRadius: BorderRadius.circular(60),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        elevation: 0,
        title: Text('Currency Converter',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.blueGrey,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(
              'INR ${result!=0 ? result.toStringAsFixed(3):result.toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 210, 200, 200),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: textEditingController,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: 'Please enter the amount in USD',
                  hintStyle: const TextStyle(color: Colors.black),
                  prefixIcon: const Icon(Icons.monetization_on),
                  prefixIconColor: Colors.black,
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder:border,
                  enabledBorder: border,

                ),
                keyboardType: TextInputType.number,
              ),
            ),
            // button

            //raised
            // appears like a text
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextButton(onPressed: convert,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text('Convert')),
            ),
          ],
        ),
      ),
    );
  }
}