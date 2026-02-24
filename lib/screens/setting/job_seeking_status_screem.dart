import 'package:flutter/material.dart';

class JobSeekingStatusScreem extends StatefulWidget {
  const JobSeekingStatusScreem({super.key});

  @override
  State<JobSeekingStatusScreem> createState() => _JobSeekingStatusScreemState();
}

class _JobSeekingStatusScreemState extends State<JobSeekingStatusScreem> {
  int _selectedStatus = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).iconTheme.color,
            size: 28,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Job Seeking Status',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            _buildRadioItem(
              value: 0,
              title: 'Actively looking for jobs',
              description:
                  'I am actively looking for job right now, and I would like to accept job invitations.',
            ),
            const SizedBox(height: 18),
            _buildDivider(),
            const SizedBox(height: 18),
            _buildRadioItem(
              value: 1,
              title: 'Passively looking for jobs',
              description:
                  'I\'m not looking for a job right now, but I am interested to accept job invitations.',
            ),
            const SizedBox(height: 18),
            _buildDivider(),
            const SizedBox(height: 18),
            _buildRadioItem(
              value: 2,
              title: 'Not looking for jobs',
              description:
                  'I\'m not looking for a job right now, please don\'t send me job invitations.',
            ),
            Spacer(),
            _buildButton(),
            SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(
        color: Theme.of(context).dividerTheme.color,
        thickness: 1.2,
      ),
    );
  }

  Widget _buildRadioItem({
    required int value,
    required String title,
    required String description,
  }) {
    final bool isSelected = _selectedStatus == value;

    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      onTap: () {
        setState(() {
          _selectedStatus = value;
        });
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _customRadio(
            selected: isSelected,
            onTap: () {
              setState(() {
                _selectedStatus = value;
              });
            },
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 15,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white70
                        : Colors.black54,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _customRadio({required bool selected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 23,
        height: 23,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? Colors.blue : Colors.blue,
            width: 3.2,
          ),
        ),
        child: selected
            ? Center(
                child: Container(
                  width: 13,
                  height: 13,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue,
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                ),
              )
            : null,
      ),
    );
  }

  Widget _buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shadowColor: Colors.blue.withValues(alpha: 0.3),
          elevation: 8,
        ),
        onPressed: () {
          // Navigator.pushNamed(context, AppRoutes.personalInfo);
        },
        child: const Text(
          "Save",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
