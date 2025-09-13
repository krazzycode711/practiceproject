class EbDynamicField {
  final String name;
  final String label;
  final String type;
  final String placeholder;
  final dynamic value; // Keep dynamic for flexibility (could be String, bool, List, etc.)
  final bool generateControl;
  final bool disable;
  final List<Map<String, dynamic>> validations;

  EbDynamicField({
    required this.name,
    required this.label,
    required this.type,
    required this.placeholder,
    this.value,
    this.generateControl = true,
    this.disable = false,
    this.validations = const [],
  });

  factory EbDynamicField.fromJson(Map<String, dynamic> json) {
    return EbDynamicField(
      name: json['name'] ?? '',
      label: json['label'] ?? '',
      type: json['type'] ?? '',
      placeholder: json['placeholder'] ?? '',
      value: json['value'],
      generateControl: json['generatecontrol'] ?? true,
      disable: json['disable'] ?? false,
      validations: List<Map<String, dynamic>>.from(json['Validations'] ?? []),
    );
  }

  /// Optional helper to check if dropdown has options
  List<Map<String, dynamic>> get staticDropdownOptions {
    if (type == 'Staticdropdown' && value is List) {
      return List<Map<String, dynamic>>.from(value);
    }
    return [];
  }
}
