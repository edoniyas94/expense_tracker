String formatAmount(double value, {int decimals = 0}) {
  final text = value.toStringAsFixed(decimals);
  final parts = text.split('.');

  // add a comma before every group of 3 digits
  final whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );

  return parts.length > 1 ? '$whole.${parts[1]}' : whole;
}
