import 'dart:math';

double areaOfCircle({required double radius}) {
  return pi * radius * radius;
}

double simpleInterest({
  required double principal,
  required double rate,
  required double time,
}) {
  return (principal * rate * time) / 100;
}
