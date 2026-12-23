import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/invitation.dart';

/// The printed card: floral frame, subject, photo and letter.
class InvitationCard extends StatelessWidget {
  const InvitationCard({required this.invitation, super.key});

  static const _ink = Color(0xFF7B3A8E);

  final Invitation invitation;

  @override
  Widget build(BuildContext context) {
    final photo = invitation.photoPath;

    // The frame's proportions, so the text always lands inside its border.
    return AspectRatio(
      aspectRatio: 736 / 1041,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.invitationFrame, fit: BoxFit.fill),
          FractionallySizedBox(
            widthFactor: 0.66,
            heightFactor: 0.68,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: 240.w,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            invitation.subject,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.risque(
                              fontSize: 22.sp,
                              color: _ink,
                            ),
                          ),
                        ),
                        CircleAvatar(
                          radius: 34.r,
                          backgroundImage: photo == null
                              ? const AssetImage(AppAssets.invitationCouple)
                              : FileImage(File(photo)),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      invitation.message,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.rochester(
                        fontSize: 18.sp,
                        height: 1.5,
                        color: _ink,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
