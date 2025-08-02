import 'dart:math';

import 'package:flutter/material.dart';

List<String> jokes = [

  "You need a hug, a nap, and maybe a donut. In that order.",
  "Are you angry or just auditioning for a role in The Hulk?",
  "Calm down. You're not the main character in a revenge movie.",
  "Don't worry, even your rage quits look adorable.",
  "You're not angry, you're just on low battery.",
  "You're not mad—you're just emotionally buffering.",
  "Relax, you're scaring the coffee.",
  "You're cute when you're angry. Like a tiny volcano with mascara.",
  "Breathe in, breathe out… now imagine throwing your problems into space.",
  "Don't worry, I checked—your crown is still on straight.",
  "If chocolate can't fix this, then it's time for ice cream.",
  "You're not angry… you're just temporarily low on coffee and patience.",
  "You're not scary, you're just passionately expressive!",
  "I brought snacks… not to fix the problem, just to survive your mood.",
  "If you were a storm, you'd still be the prettiest one in the forecast.",
];
double getRandomX(BuildContext context, {double buttonWidth = 80}) {
  double screenWidth = MediaQuery.of(context).size.width;
  double middleStart = screenWidth / 3;
  double middleEnd = 2 * screenWidth / 3;
  double maxLeft = middleStart - buttonWidth;
  double minRight = middleEnd;
  double maxRight = screenWidth - buttonWidth;
  double value;

  if (Random().nextBool()) {
    // Left area
    value = Random().nextDouble() * maxLeft;
  } else {
    // Right area
    value = minRight + Random().nextDouble() * (maxRight - minRight);
  }
  return value.clamp(0, screenWidth - buttonWidth);
}

double getRandomY(BuildContext context, {double buttonHeight = 50}) {
  double screenHeight = MediaQuery.of(context).size.height;
  double middleStart = screenHeight / 3;
  double middleEnd = 2 * screenHeight / 3;
  double maxTop = middleStart - buttonHeight;
  double minBottom = middleEnd;
  double maxBottom = screenHeight - buttonHeight;
  double value;

  if (Random().nextBool()) {
    // Top area
    value = Random().nextDouble() * maxTop;
  } else {
    // Bottom area
    value = minBottom + Random().nextDouble() * (maxBottom - minBottom);
  }
  return value.clamp(0, screenHeight - buttonHeight);
}
