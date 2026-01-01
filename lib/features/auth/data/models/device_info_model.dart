class DeviceInfoModel {
  final String browser;
  final String os;
  final String device;
  final String screen;
  final String timezone;
  final String language;
  final String timestamp;

  DeviceInfoModel({
    required this.browser,
    required this.os,
    required this.device,
    required this.screen,
    required this.timezone,
    required this.language,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'browser': browser,
      'os': os,
      'device': device,
      'screen': screen,
      'timezone': timezone,
      'language': language,
      'timestamp': timestamp,
    };
  }

  factory DeviceInfoModel.fromJson(Map<String, dynamic> json) {
    return DeviceInfoModel(
      browser: json['browser'] ?? '',
      os: json['os'] ?? '',
      device: json['device'] ?? '',
      screen: json['screen'] ?? '',
      timezone: json['timezone'] ?? '',
      language: json['language'] ?? '',
      timestamp: json['timestamp'] ?? '',
    );
  }

  // Factory constructor to create default device info
  factory DeviceInfoModel.defaultInfo() {
    return DeviceInfoModel(
      browser: 'Unknown',
      os: 'Unknown',
      device: 'mobile',
      screen: '0x0',
      timezone: 'UTC',
      language: 'en',
      timestamp: DateTime.now().toIso8601String(),
    );
  }
}
