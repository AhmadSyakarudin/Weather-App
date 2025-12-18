import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InfoCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String textValue;
  final String textLabel;
  final double valueFontSize;
  final double labelFontSize;

  const InfoCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.textValue,
    required this.textLabel,
    required this.valueFontSize,
    required this.labelFontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 120,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 30),
          SizedBox(height: 6),
          Text(textValue, style: GoogleFonts.poppins(
            fontSize: valueFontSize,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
          
          ), 
          SizedBox(height: 5),
          Text(textLabel, style: GoogleFonts.poppins(
            fontSize: labelFontSize,
            fontWeight: FontWeight.w500,
            color: Colors.grey
          ))
        ],
      ),
    );
  }
}