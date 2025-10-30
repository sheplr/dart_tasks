class Shape {
  double? height;
  double? width;

  Shape({this.height, this.width});

  double area() => height! * width!;

  Shape.asSquare({required double side}) {
    height = side;
    width = side;
  }

  
  Shape.fromMap(Map<String, double> map) {
    height = map['height'];
    width = map['width'];
  }
}

void main() {
  Shape rectangle = Shape(height: 20, width: 10);
  print('rectangle.area: ${rectangle.area()}');

  Shape square = Shape.asSquare(side: 4);
  print('square.area: ${square.area()}');

  Shape s = Shape.fromMap({'height': 8, 'width': 16});
  print('s.area: ${s.area()}');
}