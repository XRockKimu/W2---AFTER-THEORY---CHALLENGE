// 1. Which key word can we use to ensure the attribute are set only once?
// Answer: Immutable objects are defined using the “final” keyword
// so the attribute are set only once.

// 2. In the method translate(dx, dy), we cannot change the attribute value…
// -> So what should we do?
// Answer: We cannot change the existing immutable objects 
// but we can use the Copying Mechanism to modify an object based on an existing
// one to create a new immutable object with the desired changes.

class Point {
  final int x; // put final for immutability
  final int y;

  Point(this.x, this.y);

// copying mechanism: changed void(motify a existing point) 
// to point(to create a new Point)
  Point translate(int dx, int dy) {
    return Point(x + dx, y + dy);
  }

  @override
  String toString() {
    return "($x - $y)";
  }
}

main() {
  // Original Before translate
  Point p1 = Point(2, 3);
  print('Original: $p1');

  Point p2 = p1.translate(1, 2);
  print("After translate: $p2");

  // Original After translate
  print("Original unchanged: $p1");

}