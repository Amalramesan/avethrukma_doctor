import 'package:doctor_avetarukma/res/resources/app_colors.dart';
import 'package:doctor_avetarukma/res/resources/app_text_style.dart';
import 'package:doctor_avetarukma/view/consultation_room/widgets/prescription_dialog/prescription_dialog_widget.dart';
import 'package:flutter/material.dart';

class FileAttachBottomSheet extends StatelessWidget {
  const FileAttachBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: GridView.count(
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildAttachOption(Icons.photo, "Gallery", () {}),
          _buildAttachOption(Icons.camera_alt, "Camera", () {}),
          _buildAttachOption(Icons.insert_drive_file, "Document", () {}),
          _buildAttachOption(Icons.audiotrack, "Audio", () {}),
          _buildAttachOption(Icons.book_rounded, "Prescription", () {
            showDialog(
              context: context,
              builder: (BuildContext context) => const PrescriptionDialog(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAttachOption(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey.shade200,
            child: Icon(icon, color: AppColors.secondry, size: 26),
          ),
          const SizedBox(height: 6),
          Text(label, style: AppStyles().herosubheading),
        ],
      ),
    );
  }
}
