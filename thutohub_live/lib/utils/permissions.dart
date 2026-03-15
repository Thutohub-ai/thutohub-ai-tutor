import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';

Future<bool> requestCameraAndMicPermissions(BuildContext context) async {
  Map<Permission, PermissionStatus> statuses = await [
    Permission.camera,
    Permission.microphone,
  ].request();

  if (statuses[Permission.camera]!.isDenied || 
      statuses[Permission.microphone]!.isDenied) {
    // You can show a dialog explaining why needed
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Camera and microphone access are required for live tutoring.')),
    );
    return false;
  }

  if (statuses[Permission.camera]!.isPermanentlyDenied || 
      statuses[Permission.microphone]!.isPermanentlyDenied) {
    openAppSettings();
    return false;
  }

  return true;
}