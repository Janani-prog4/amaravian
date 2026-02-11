import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final Color themeRed = Color(0xFFD32F2F);

  final _rollNoController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameController = TextEditingController();
  final _fatherNameController = TextEditingController();
  final _nickNameController = TextEditingController();

  String? selectedBatch;
  String? selectedHouse;

  @override
  void initState() {
    super.initState();
    _rollNoController.addListener(_updateButtonState);
    _passwordController.addListener(_updateButtonState);
    _confirmPasswordController.addListener(_updateButtonState);
    _nameController.addListener(_updateButtonState);
  }

  void _updateButtonState() {
    setState(() {});
  }

  @override
  void dispose() {
    _rollNoController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameController.dispose();
    _fatherNameController.dispose();
    _nickNameController.dispose();
    super.dispose();
  }

  bool get isFormValid {
    return _rollNoController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty &&
        _confirmPasswordController.text.isNotEmpty &&
        _nameController.text.isNotEmpty &&
        selectedBatch != null &&
        selectedHouse != null;
  }

  final List<String> batchList = List.generate(
      (2033 - 1962) + 1,
          (index) => (1962 + index).toString()
  ).reversed.toList();

  final List<String> houseList = ["Chera", "Chozha", "Pandya", "Valluvar", "Bharathi"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 70,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'GreatVibes',
                fontStyle: FontStyle.italic,
              ),
              children: [
                TextSpan(text: 'A', style: TextStyle(color: themeRed, fontSize: 24)),
                TextSpan(text: 'maravian ', style: TextStyle(color: Colors.black87)),
                TextSpan(text: 'A', style: TextStyle(color: themeRed, fontSize: 24)),
                TextSpan(text: 'lumni ', style: TextStyle(color: Colors.black87)),
                TextSpan(text: 'A', style: TextStyle(color: themeRed, fontSize: 24)),
                TextSpan(text: 'ssociation', style: TextStyle(color: Colors.black87)),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: Colors.grey[200],
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
              child: Row(
                children: [
                  Text("Step", style: TextStyle(fontSize: 18, color: Colors.grey[600])),
                  SizedBox(width: 5),
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: themeRed,
                    child: Text("1", style: TextStyle(color: Colors.white, fontSize: 14)),
                  ),
                  SizedBox(width: 15),
                  Text(
                    "Account Details",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: themeRed),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFormRow("Roll No *", _rollNoController, false),
                  _buildFormRow("Password *", _passwordController, true),
                  _buildFormRow("Re-enter Password *", _confirmPasswordController, true),
                  _buildFormRow("Your Name *", _nameController, false),
                  _buildFormRow("Initial / Father Name", _fatherNameController, false),
                  _buildFormRow("Nick Name", _nickNameController, false),

                  _buildDropdownRow("Batch *", batchList, selectedBatch, (val) {
                    setState(() {
                      selectedBatch = val;
                    });
                  }),

                  _buildDropdownRow("House *", houseList, selectedHouse, (val) {
                    setState(() {
                      selectedHouse = val;
                    });
                  }),


                  SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isFormValid ? () {} : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: themeRed,
                        disabledBackgroundColor: Colors.grey[400],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "NEXT",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.2),
                          ),
                          SizedBox(width: 10),
                          Icon(Icons.keyboard_double_arrow_right, size: 18),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 40),
                  Center(
                    child: Text(
                      "Copyrights 2007. Amaravian Alumni Association.\nAll Rights Reserved.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 10, color: Colors.grey[600], height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormRow(String label, TextEditingController controller, bool isPassword) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5.0),
            child: Text(":"),
          ),
          Expanded(
            flex: 7,
            child: SizedBox(
              height: 38,
              child: TextField(
                controller: controller,
                obscureText: isPassword,
                onChanged: (value) => _updateButtonState(),
                style: TextStyle(fontSize: 13),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey[300]!)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: themeRed)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownRow(String label, List<String> items, String? value, Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5.0),
            child: Text(":"),
          ),
          Expanded(
            flex: 7,
            child: SizedBox(
              height: 38,
              child: DropdownButtonFormField<String>(
                value: value,
                isExpanded: true,
                iconSize: 20,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey[300]!)),
                ),
                items: items.map((item) => DropdownMenuItem(value: item, child: Text(item, style: TextStyle(fontSize: 12)))).toList(),
                onChanged: (val) {
                  onChanged(val);
                  _updateButtonState();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}