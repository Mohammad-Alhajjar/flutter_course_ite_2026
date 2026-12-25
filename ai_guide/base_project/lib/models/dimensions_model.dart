// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

class Dimensions {
       final double? width;
    final double? height;
    final double? depth;
  Dimensions({
    this.width,
    this.height,
    this.depth,
  });

  Dimensions copyWith({
    double? width,
    double? height,
    double? depth,
  }) {
    return Dimensions(
      width: width ?? this.width,
      height: height ?? this.height,
      depth: depth ?? this.depth,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'width': width,
      'height': height,
      'depth': depth,
    };
  }

  factory Dimensions.fromMap(Map<String, dynamic> map) {
    return Dimensions(
      width: map['width'] != null ? map['width'] as double : null,
      height: map['height'] != null ? map['height'] as double : null,
      depth: map['depth'] != null ? map['depth'] as double : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Dimensions.fromJson(String source) => Dimensions.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Dimensions(width: $width, height: $height, depth: $depth)';

  @override
  bool operator ==(covariant Dimensions other) {
    if (identical(this, other)) return true;
  
    return 
      other.width == width &&
      other.height == height &&
      other.depth == depth;
  }

  @override
  int get hashCode => width.hashCode ^ height.hashCode ^ depth.hashCode;
}
