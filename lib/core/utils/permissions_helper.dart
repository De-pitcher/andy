import 'package:permission_handler/permission_handler.dart';
import '../utils/logger.dart';

/// Helper class for managing permissions
class PermissionsHelper {
  // Private constructor
  PermissionsHelper._();

  /// Request microphone permission
  static Future<bool> requestMicrophonePermission() async {
    Logger.permissionRequest('Microphone');
    final status = await Permission.microphone.request();
    final granted = status.isGranted;
    Logger.permissionResult('Microphone', granted);
    return granted;
  }

  /// Check if microphone permission is granted
  static Future<bool> hasMicrophonePermission() async {
    return await Permission.microphone.isGranted;
  }

  /// Request storage permission (for future use)
  static Future<bool> requestStoragePermission() async {
    Logger.permissionRequest('Storage');
    final status = await Permission.storage.request();
    final granted = status.isGranted;
    Logger.permissionResult('Storage', granted);
    return granted;
  }

  /// Request notification permission (for MVP 5)
  static Future<bool> requestNotificationPermission() async {
    Logger.permissionRequest('Notification');
    final status = await Permission.notification.request();
    final granted = status.isGranted;
    Logger.permissionResult('Notification', granted);
    return granted;
  }

  /// Request phone permission (for MVP 4)
  static Future<bool> requestPhonePermission() async {
    Logger.permissionRequest('Phone');
    final status = await Permission.phone.request();
    final granted = status.isGranted;
    Logger.permissionResult('Phone', granted);
    return granted;
  }

  /// Request contacts permission (for MVP 4)
  static Future<bool> requestContactsPermission() async {
    Logger.permissionRequest('Contacts');
    final status = await Permission.contacts.request();
    final granted = status.isGranted;
    Logger.permissionResult('Contacts', granted);
    return granted;
  }

  /// Request SMS permission (for MVP 4)
  static Future<bool> requestSmsPermission() async {
    Logger.permissionRequest('SMS');
    final status = await Permission.sms.request();
    final granted = status.isGranted;
    Logger.permissionResult('SMS', granted);
    return granted;
  }

  /// Request calendar permission (for MVP 4)
  static Future<bool> requestCalendarPermission() async {
    Logger.permissionRequest('Calendar');
    final status = await Permission.calendar.request();
    final granted = status.isGranted;
    Logger.permissionResult('Calendar', granted);
    return granted;
  }

  /// Request location permission (for MVP 6)
  static Future<bool> requestLocationPermission() async {
    Logger.permissionRequest('Location');
    final status = await Permission.location.request();
    final granted = status.isGranted;
    Logger.permissionResult('Location', granted);
    return granted;
  }

  /// Open app settings if permission is permanently denied
  static Future<void> openAppSettings() async {
    Logger.info('Opening app settings', tag: 'Permission');
    await openAppSettings();
  }

  /// Check permission status
  static Future<PermissionStatus> checkPermission(Permission permission) async {
    return await permission.status;
  }

  /// Check if permission is permanently denied
  static Future<bool> isPermissionPermanentlyDenied(Permission permission) async {
    final status = await permission.status;
    return status.isPermanentlyDenied;
  }
}
