import 'package:flutter/material.dart';

class FilterOptionScreen extends StatefulWidget {
  const FilterOptionScreen({super.key});

  @override
  _FilterOptionScreenState createState() => _FilterOptionScreenState();
}

class _FilterOptionScreenState extends State<FilterOptionScreen> {
  RangeValues _salaryRange = const RangeValues(5000, 50000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.close), onPressed: () {}),
        title: Text(
          'Filter Options',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: _buildTopTabs(),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildSalarySection(),
          _buildExpansionSection("Work Type", [
            _buildRadioItem("Onsite (Work from Office)", true),
            _buildRadioItem("Remote (Work from Home)", false),
          ]),
          _buildExpansionSection("Job Level", [
            _buildCheckboxItem("Internship / OJT", false),
            _buildCheckboxItem("Entry Level", false),
            _buildCheckboxItem("Associate / Supervisor", true),
            _buildCheckboxItem("Mid-Senior Level", true),
          ]),
          // Add other sections (Experience, Education) here...
        ],
      ),
      bottomNavigationBar: _buildBottomButtons(),
    );
  }

  // --- UI Components ---

  Widget _buildTopTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _tabItem("Location & Salary", true),
        _tabItem("Work Type", false),
        _tabItem("Job Level", false),
      ],
    );
  }

  Widget _tabItem(String title, bool isActive) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isActive ? Colors.blue : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Text(
        title,
        style: TextStyle(color: isActive ? Colors.blue : Colors.grey),
      ),
    );
  }

  Widget _buildExpansionSection(String title, List<Widget> children) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        children: children,
      ),
    );
  }

  Widget _buildSalarySection() {
    return _buildExpansionSection("Location & Salary", [
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.location_on),
                hintText: "United States",
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            RangeSlider(
              values: _salaryRange,
              min: 0,
              max: 100000,
              onChanged: (val) => setState(() => _salaryRange = val),
            ),
            Text("per month", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    ]);
  }

  Widget _buildCheckboxItem(String title, bool value) {
    return CheckboxListTile(
      title: Text(title),
      value: value,
      onChanged: (bool? newValue) {},
      controlAffinity: ListTileControlAffinity.leading,
    );
  }

  Widget _buildRadioItem(String title, bool selected) {
    return RadioListTile(
      title: Text(title),
      value: selected,
      groupValue: true,
      onChanged: (val) {},
    );
  }

  Widget _buildBottomButtons() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade50,
                foregroundColor: Colors.blue,
                elevation: 0,
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text("Reset"),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text("Apply"),
            ),
          ),
        ],
      ),
    );
  }
}
