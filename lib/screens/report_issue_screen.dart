import 'package:civic_indian/widgets/app_color.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:gradient_glow_border/gradient_glow_border.dart';
import 'package:image_picker/image_picker.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final ImagePicker imageEditingController = ImagePicker();
  final TextEditingController locationEditingController = TextEditingController();
  final TextEditingController observationEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        backgroundColor: kBackground,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 24,
                  width: 180,
                  decoration: BoxDecoration(
                    border: Border.all(color: kBorder),
                    borderRadius: BorderRadius.circular(12),
                    color: kHighlight,
                  ),
                  padding: EdgeInsets.all(4),
                  child: Center(
                    child: Text(
                      'AI - POWERED CIVIC ADVOCACY',
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 8.8,
                        color: kText,
                      ),
                    ),
                  ),
                ),
                Text(
                  'Voice your civic concern.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                Text(
                  'Upload a photo and we draft a professional petition for you.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'IMAGE EVIDENCE *',
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: kPrimary,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          
                        },
                        child: DottedBorder(
                          options: RoundedRectDottedBorderOptions(
                            radius: Radius.circular(12),
                            dashPattern: [4],
                            strokeWidth: 1.6,
                            color: kPrimary,
                            padding: EdgeInsets.all(0),
                          ),
                          child: Container(
                            height: 200,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: kPrimarySoft,
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  backgroundColor: kCard,
                                  foregroundColor: kPrimary,
                                  radius: 24,
                                  child: Icon(Icons.camera_alt_outlined),
                                ),
                                Text(
                                  'Tap to add a photo',
                                  style: Theme.of(context).textTheme.bodyMedium!
                                      .copyWith(fontSize: 16),
                                ),
                                Text(
                                  'Camera or gallery',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodySmall!.copyWith(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
            
                //Location
                SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'INCIDENT LOCATION *',
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: kPrimary,
                        ),
                      ),
                      Container(
                        height: 48,
                        width: double.infinity * .9,
                        decoration: BoxDecoration(
                          color: kCard,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TextFormField(
                          controller: locationEditingController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: kBorder),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            fillColor: kCard,
                            focusColor: kCard,
                            hoverColor: kPrimarySoft,
                          ),
                          maxLines: 1,
                          keyboardType: TextInputType.streetAddress,
                          textAlign: TextAlign.justify,
                          textAlignVertical: TextAlignVertical.top,
                          cursorHeight: 24,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
            
                //Observation
                SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'RESIDENT OBSERVATIONS (OPTIONAL)',
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: kPrimary,
                        ),
                      ),
                      Container(
                        height: 160,
                        width: double.infinity * .9,
                        decoration: BoxDecoration(
                          color: kCard,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TextField(
                          controller: observationEditingController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: kBorder),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            fillColor: kCard,
                            focusColor: kCard,
                            hoverColor: kPrimarySoft,
                          ),
                          maxLines: 6,
                          keyboardType: TextInputType.streetAddress,
                          textAlign: TextAlign.justify,
                          textAlignVertical: TextAlignVertical.top,
                          cursorHeight: 24,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Material(
                  color: Colors.transparent,
                  clipBehavior: Clip.hardEdge,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    splashColor: kPrimarySoft,
                    onTap: () {
                      print('Generate docs');
                    },
                    child: Container(
                      height: 40,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [kPrimarySoft, kPrimary, kPrimarySoft],
                        ),
                      ),
                      child: GradientGlowBorder.solid(
                        borderRadius: BorderRadius.circular(12),
                        colors: [kPrimary, kAccent],
                        glowOpacity: 1,
                        animationDuration: Duration(seconds: 2),
                        child: Center(
                          child: Text(
                            'Generate advocacy docs ✦',
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(color: kCard, fontSize: 16),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
