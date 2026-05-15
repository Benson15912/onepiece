class SetInfo {
  final String setId;
  final String setName;

  const SetInfo({required this.setId, required this.setName});

  factory SetInfo.fromJson(Map<String, dynamic> json) => SetInfo(
        setId: json['set_id']?.toString() ?? '',
        setName: json['set_name']?.toString() ?? '',
      );

  // Strip dash for use in API URL path: "OP-01" → "OP01"
  String get urlId => setId.replaceAll('-', '');
}
