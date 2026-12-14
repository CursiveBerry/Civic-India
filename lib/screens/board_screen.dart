import 'package:civic_indian/screens/report_issue_screen.dart';
import 'package:civic_indian/widgets/app_color.dart';
import 'package:flutter/material.dart';

class BoardScreen extends StatefulWidget {
  const BoardScreen({super.key});

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.widthOf(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: Center(
            child: Column(
              children: [
                Container(
                  height: 224,
                  width: screenWidth * .9,
                  decoration: BoxDecoration(
                    border: BoxBorder.all(color: kBorder, width: 1.6),
                    borderRadius: BorderRadius.circular(16),
                    color: kBackground,
                  ),
                  padding: EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Community Board',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Text(
                        'Reports from your area, with live response status.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Spacer(),
                      Row(
                        children: [
                          buildStatusCard('TOTAL', 3, kText, screenWidth),
                          Spacer(),
                          buildStatusCard(
                            'HIGH PRIORITY',
                            2,
                            kAccent,
                            screenWidth,
                          ),
                          Spacer(),
                          buildStatusCard('RESOLVED', 1, kSuccess, screenWidth),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: SizedBox(
        height: 40,
        child: FloatingActionButton.extended(
          onPressed: () {
            print('Report Issue');
            setState(() {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ReportIssueScreen()),
              );
            });
          },
          backgroundColor: kPrimary,
          foregroundColor: kCard,
          icon: Icon(Icons.add, size: 16),
          label: Text('Report Issue', textAlign: TextAlign.end),
        ),
      ),
    );
  }

  Widget buildStatusCard(
    String statusTag,
    int statusNo,
    Color statusColor,
    double screenWidth,
  ) {
    return Container(
      height: 88,
      width: screenWidth * .27,
      decoration: BoxDecoration(
        border: Border.all(color: kBorder),
        borderRadius: BorderRadius.circular(16),
        color: kCard,
      ),
      padding: EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            statusTag,
            style: Theme.of(
              context,
            ).textTheme.bodySmall!.copyWith(fontSize: 12),
          ),
          Spacer(),
          Text(
            '$statusNo',
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }
}
