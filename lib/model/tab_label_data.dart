
/// Represents all the data needed for the label.
/// This includes:
/// - Text
/// - Font
/// - Font Size
class TabLabelData {
  final String _labelText;
  final double _labelFontSize;

  TabLabelData({String labelText = "", double fontSize = 20 }): _labelFontSize = fontSize,_labelText = labelText;

  TabLabelData copyWith({String? labelText, double? fontSize}) {
    return TabLabelData(labelText:  labelText ?? _labelText, fontSize:  fontSize ?? _labelFontSize);
  }

  String get labelText => _labelText;
  double get labelFontSize => _labelFontSize;
}