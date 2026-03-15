class Fund {
  final int? id;
  final String? name;
  final double? minimumAmount;
  final String? category;
  final bool subscribed;

  const Fund({
    this.id,
    this.name,
    this.minimumAmount,
    this.category,
    this.subscribed = false,
  });

  Fund copyWith({
    int? id,
    String? name,
    double? minimumAmount,
    String? category,
    bool? subscribed,
  }) {
    return Fund(
      id: id ?? this.id,
      name: name ?? this.name,
      minimumAmount: minimumAmount ?? this.minimumAmount,
      category: category ?? this.category,
      subscribed: subscribed ?? this.subscribed,
    );
  }
}
