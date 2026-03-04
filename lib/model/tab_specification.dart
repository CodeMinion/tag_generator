
/// Specification for a given tap, it should include its size in mm
/// as well as a safe zone also in mm which represents the maximum area
/// where text can fit.
class TabSpecification {

  /// Width in millimeters
  final double width;
  // Height in millimeters.
  final double height;

  TabSpecification({required this.width, required this.height});
}